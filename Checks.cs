using System;
using System.IO;
using System.Linq;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Collections.Generic;
using System.Diagnostics;
namespace Practice
{
    internal partial class Shop
    {
        static void Snap(Window w,string file)
        {
            var content=(FrameworkElement)w.Content;
            var size=new Size(w.Width-16,w.Height-40);
            content.Measure(size);
            content.Arrange(new Rect(size));
            content.UpdateLayout();
            var bmp=new RenderTargetBitmap((int)size.Width,(int)size.Height,96,96,PixelFormats.Pbgra32);
            var visual=new DrawingVisual();
            using(var g=visual.RenderOpen())g.DrawRectangle(Brushes.White,null,new Rect(size));
            bmp.Render(visual);
            bmp.Render(content);
            var png=new PngBitmapEncoder();
            png.Frames.Add(BitmapFrame.Create(bmp));
            using(var f=File.Create(file)) png.Save(f);
        }
        public static void RunChecks(string root)
        {
            System.Globalization.CultureInfo.CurrentCulture = new System.Globalization.CultureInfo("ru-RU");
            var folder=Path.Combine(root,"docs");
            Directory.CreateDirectory(folder);
            var log=Path.Combine(folder,"Checks.txt");
            File.WriteAllText(log,DateTime.Now.ToString()+"\n");
            void Check(bool success,string note)
            {
                if(!success)throw new Exception(note);
                Debug.WriteLine(note);
                File.AppendAllText(log,"OK  "+note+"\n");
            }
            try
            {
                var app=new Shop(root);
                var db=app.db;
                void Shot(int n,Window w=null)=>Snap(w??app.main,Path.Combine(folder,n+".png"));
                Shot(1);
                int total=db.Products().Length;
                Check(total==(db.Name.EndsWith("Materials")?30:10),"Гость. Карточек в каталоге "+total);
                app.Catalog();
                Shot(2);
                bool denied=false;
                try {db.Orders();} catch(UnauthorizedAccessException){denied=true;}
                Check(denied&&!db.Staff,"Гость. Просмотр заказов закрыт");
                Check(!db.Login("invalid","invalid"),"Отказ при неверном пароле");
                var accounts=File.ReadAllLines(Path.Combine(root,"demo.txt"));
                void Enter(int i)
                {
                    var pair=accounts[i].Split('|');
                    Check(db.Login(pair[0],pair[1])&&db.Person==pair[2]&&db.Role==pair[3],db.Role+" • "+db.Person);
                    app.Catalog();
                }
                Enter(2);
                Shot(8);
                Check(!db.Staff&&db.Products("нетсовпадений").Length==total,"Клиент. Полный каталог без фильтра");
                app.LoginPage();
                Check(db.Person=="Гость","Клиент. Сеанс завершён");
                Enter(1);
                var first=db.Products()[0];
                app.maker.SelectedValue=first["MakerId"];
                app.sort.SelectedIndex=4;
                app.search.Text=first["Name"].ToString().Split(' ')[0];
                Shot(7);
                Check(db.Staff&&!db.Admin&&app.list.Children.Count>0&&db.Products("zzz000нет").Length==0,"Менеджер. Совместный поиск, фильтр и сортировка");
                for(int i=1;i<=6;i++)
                {
                    var values=db.Products("",0,i).Select(x=>Convert.ToDecimal(x[new[]{"Stock","Price","Discount"}[(i-1)/2]])).ToArray();
                    Check(values.SequenceEqual(i%2==1?values.OrderBy(x=>x):values.OrderByDescending(x=>x)),"Сортировка "+i);
                }
                app.OrderPage();
                Shot(9);
                denied=false;
                try {db.Delete(false,-1);} catch(UnauthorizedAccessException){denied=true;}
                Check(db.Orders().Length==10&&denied,"Менеджер. 10 заказов, запись запрещена");
                Enter(0);
                Shot(3);
                Shot(4,app.Editor(false));
                Shot(10,app.Editor(false,first));
                app.OrderPage();
                Shot(5);
                Shot(6,app.Editor(true));
                Shot(11,app.Editor(true,db.Orders()[0]));
                Check(db.Admin && (int)db.Read("SELECT COUNT(*) FROM Items").Rows[0][0]==20,"20 позиций заказов");
                Backup(db,folder,Check);
                int id=db.SaveProduct(0,"UP"+Guid.NewGuid().ToString("N"),"Тест","шт.",25.50m,1,1,1,15,7,"Проверка",null);
                var sku="T"+Guid.NewGuid().ToString("N");
                db.SaveProduct(id,sku,"Тест 2","шт.",30m,1,1,1,18,0,"Проверка",null);
                Check(db.Products(sku).Length==1,"Администратор. Создание и изменение товара");
                var lines=new Dictionary<int,int>{{id,2}};
                int order=db.SaveOrder(0,7,1,DateTime.Today,DateTime.Today.AddDays(1),951,1,lines);
                denied=false;
                try {db.Delete(false,id);} catch(InvalidOperationException){denied=true;}
                Check(denied,"Запрет удаления связанного товара");
                db.SaveOrder(order,7,2,DateTime.Today,DateTime.Today.AddDays(2),952,2,lines);
                Check(db.Orders().Any(r=>(int)r["Id"]==order&&(int)r["Code"]==952),"Администратор. Создание и изменение заказа");
                db.Delete(true,order);
                db.Delete(false,id);
                Check(db.Products().Length==total&&db.Orders().Length==10,"Тестовые записи удалены");
                Check(true,"DONE");
            }
            catch(Exception e){File.AppendAllText(log,e.ToString());}
        }
        static void Backup(Database db,string folder,Action<bool,string> check)
        {
            var file=Path.Combine(folder,"user 01.bak");
            string copy=db.Name+"Test"+Guid.NewGuid().ToString("N").Substring(0,8);
            using(var cn=new SqlConnection(db.Server+"master"))
            {
                cn.Open();
                void Exec(string sql)
                {
                    using(var cmd=new SqlCommand(sql,cn))
                    {
                        cmd.CommandTimeout=300;
                        cmd.Parameters.AddWithValue("@file",file);
                        cmd.ExecuteNonQuery();
                    }
                }
                if(!File.Exists(file)) Exec("BACKUP DATABASE ["+db.Name+"] TO DISK=@file WITH COPY_ONLY,CHECKSUM");
                Exec("RESTORE VERIFYONLY FROM DISK=@file WITH CHECKSUM");
                check(true,"VERIFYONLY • "+db.Name+" • "+new FileInfo(file).Length+" байт");
                string path=folder.Replace("'","''")+"\\"+copy;
                Exec("RESTORE DATABASE ["+copy+"] FROM DISK=@file WITH MOVE N'"+db.Name+"' TO N'"+path+".mdf', MOVE N'"+db.Name+"_log' TO N'"+path+".ldf'");
                try
                {
                    Exec("DBCC CHECKDB (["+copy+"]) WITH NO_INFOMSGS");
                    int n=(int)new SqlCommand("SELECT COUNT(*) FROM ["+copy+"].dbo.Items",cn).ExecuteScalar();
                    check(n==20,"RESTORE • "+copy+" • DBCC CHECKDB • позиций "+n);
                }
                finally {Exec("DROP DATABASE ["+copy+"]");}
            }
        }
    }
}

