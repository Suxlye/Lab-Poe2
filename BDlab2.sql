CREATE DATABASE VentasElectronica;
GO

USE  VentasElectronica;
GO

-- Tabla Clientes
CREATE TABLE Clientes (
    ID_Cliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100),
    Telefono NVARCHAR(20),
    Direccion NVARCHAR(200)
);

CREATE TABLE Empleados (
    ID_Empleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Cargo NVARCHAR(50),
    Salario DECIMAL(10,2),
    Email NVARCHAR(100)
);

CREATE TABLE Productos (
    ID_Producto INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    Categoria NVARCHAR(50)
);

CREATE TABLE Ventas (
    ID_Venta INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATETIME NOT NULL,
    ID_Cliente INT NOT NULL,
    ID_Empleado INT NOT NULL,
    Total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado)
);

CREATE TABLE DetalleVenta (
    ID_Detalle INT IDENTITY(1,1) PRIMARY KEY,
    ID_Venta INT NOT NULL,
    ID_Producto INT NOT NULL,
    Cantidad INT NOT NULL,
    Precio_Unit DECIMAL(10,2) NOT NULL,
    Subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (ID_Venta) REFERENCES Ventas(ID_Venta),
    FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

--aqui estare insertando datos de ejemplo
INSERT INTO Clientes (Nombre, Email, Telefono, Direccion) VALUES
('Juan Pérez', 'juan@email.com', '1234-5678', 'Calle 123, Ciudad'),
('María García', 'maria@email.com', '2345-6789', 'Avenida 456, Ciudad'),
('Carlos López', 'carlos@email.com', '3456-7890', 'Boulevard 789, Ciudad');

INSERT INTO Empleados (Nombre, Cargo, Salario, Email) VALUES
('Ana Rodríguez', 'Vendedor', 1500.00, 'ana@tienda.com'),
('Pedro Martínez', 'Gerente', 2500.00, 'pedro@tienda.com');

INSERT INTO Productos (Nombre, Precio, Stock, Categoria) VALUES
('Laptop HP', 800.00, 10, 'Computadoras'),
('Tablet Samsung', 300.00, 15, 'Tablets'),
('Smartphone Xiaomi', 250.00, 20, 'Celulares'),
('Auriculares Sony', 150.00, 30, 'Accesorios');