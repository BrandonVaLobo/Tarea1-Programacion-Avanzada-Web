using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea1_PAW
{
    public partial class SeleccionadorProductos : System.Web.UI.Page
    {
        public static List<Producto> Productos = new List<Producto>
    {
            new Producto{IDProducto=1, Nombre="Laptop Dell Inspiron", Descripcion="Laptop 15'' Intel i5 8GB RAM 256GB SSD", Cantidad=10},
            new Producto{IDProducto=2, Nombre="Laptop HP Pavilion", Descripcion="Laptop 14'' AMD Ryzen 5 8GB RAM 512GB SSD", Cantidad=8},
            new Producto{IDProducto=3, Nombre="Smartphone Samsung Galaxy S23", Descripcion="Pantalla AMOLED 6.1'' 128GB", Cantidad=15},
            new Producto{IDProducto=4, Nombre="Smartphone iPhone 14", Descripcion="Pantalla OLED 6.1'' 128GB", Cantidad=12},
            new Producto{IDProducto=5, Nombre="Tablet iPad 10.2''", Descripcion="Wi-Fi 64GB Chip A13 Bionic", Cantidad=20},
            new Producto{IDProducto=6, Nombre="Tablet Samsung Galaxy Tab S8", Descripcion="Pantalla 11'' 128GB", Cantidad=18},
            new Producto{IDProducto=7, Nombre="Monitor LG UltraWide 29''", Descripcion="2560x1080 IPS HDMI", Cantidad=7},
            new Producto{IDProducto=8, Nombre="Monitor Dell 24''", Descripcion="Full HD IPS 75Hz", Cantidad=9},
            new Producto{IDProducto=9, Nombre="Teclado Mecánico Logitech", Descripcion="Switch Red RGB", Cantidad=25},
            new Producto{IDProducto=10, Nombre="Mouse Inalámbrico Logitech MX Master 3", Descripcion="Mouse Ergonomico Bluetooth", Cantidad=30},
            new Producto{IDProducto=11, Nombre="Auriculares Sony WH-1000XM5", Descripcion="Cancelación activa de ruido", Cantidad=5},
            new Producto{IDProducto=12, Nombre="Auriculares Inalámbricos Apple AirPods Pro", Descripcion="2da generación", Cantidad=14},
            new Producto{IDProducto=13, Nombre="Disco Duro Externo Seagate 2TB", Descripcion="USB 3.0", Cantidad=40},
            new Producto{IDProducto=14, Nombre="SSD Samsung 980 PRO 1TB", Descripcion="NVMe PCIe 4.0", Cantidad=22},
            new Producto{IDProducto=15, Nombre="Router WiFi 6 TP-Link Archer AX50", Descripcion="Doble banda", Cantidad=16},
        };

        [WebMethod]
        public static List<string> BuscarProductos(string digitado)
        {
            // Busca coincidencias en memoria
            return Productos
                    .Where(p => p.Nombre.ToLower().Contains(digitado.ToLower()))
                    .Select(p => p.Nombre)
                    .ToList();
        }

        [WebMethod]
        public static Producto ObtenerProducto(string nombre)
        {
            return Productos.FirstOrDefault(p => p.Nombre == nombre);
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }
    }
}