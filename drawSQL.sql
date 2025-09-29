CREATE TABLE Usuario(
    id_usuario INT NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    telefono VARCHAR(200) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    mail VARCHAR(200) NOT NULL,
    PRIMARY KEY(id_usuario)
);
CREATE TABLE autores(
    id_autor INT NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    fecha_nac VARCHAR(200) NOT NULL,
    nacionalidad VARCHAR(200) NOT NULL,
    PRIMARY KEY(id_autor)
);
CREATE TABLE categoria(
    id_categoria INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre ENUM('terror, accion, romance, comedia, misterio, suspenso') NOT NULL
);
CREATE TABLE metodo_pago(
    id_met_pago INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL
);
CREATE TABLE inventario(
    id_inventario INT NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    cantidad INT NOT NULL,
    PRIMARY KEY(id_inventario)
);
CREATE TABLE libros(
    id_libro INT NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    fecha_public DATETIME NOT NULL,
    id_autor VARCHAR(200) NOT NULL,
    isbn VARCHAR(200) NOT NULL,
    id_editorial INT NOT NULL,
    id_inventario_fk INT NOT NULL,
    FOREIGN KEY (id_inventario_fk) REFERENCES inventario(id_inventario),
    PRIMARY KEY(id_libro)
);
CREATE TABLE autor_libro(
    id_autor_libro INT NOT NULL,
    id_libro_fk INT NOT NULL,
    id_autor_fk INT NOT NULL,
    FOREIGN KEY (id_libro_fk) REFERENCES libros(id_libro),
    FOREIGN KEY (id_autor_fk) REFERENCES autores(id_autor),
    PRIMARY KEY(id_autor_libro)
);
CREATE TABLE pedido(
    id_pedido INT NOT NULL,
    id_usuario_fk INT NOT NULL,
    id_det_pedido_fk INT NOT NULL,
    FOREIGN KEY (id_usuario_fk) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_det_pedido_fk) REFERENCES detalle_pedido(id_det_pedido),
    PRIMARY KEY(id_pedido)
);
CREATE TABLE detalle_pedido(
    id_libro_fk INT NOT NULL,
    id_pedido_fk INT NOT NULL,
    cantidad INT NOT NULL,
    FOREIGN KEY (id_libro_fk) REFERENCES libros(id_libro),
    FOREIGN KEY (id_pedido_fk) REFERENCES pedido(id_pedido),
    PRIMARY KEY(id_det_pedido)
);
CREATE TABLE libro_categoria(
    id_libro_categoria INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_libro_fk INT NOT NULL,
    id_categoria_fk INT NOT NULL,
    FOREIGN KEY (id_libro_fk) REFERENCES libros(id_libro),
    FOREIGN KEY (id_categoria_fk) REFERENCES categoria(id_categoria),
);
CREATE TABLE transaccion(
    id_transaccion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_pedido_fk INT NOT NULL,
    fecha_tran DATETIME NOT NULL,
    id_met_pago INT NOT NULL,
    FOREIGN KEY (id_pedido_fk) REFERENCES pedido(id_pedido),
);
