CREATE TABLE IF NOT EXISTS `perpustakaan`.`peminjaman` 
( 
    `id` INT NOT NULL AUTO_INCREMENT, 
    `tanggal` DATE NULL, 
    PRIMARY KEY (`id`)
) ENGINE = InnoDB;



CREATE TABLE IF NOT EXISTS `perpustakaan`.`buku` 
( 
    `id` INT NOT NULL AUTO_INCREMENT, 
    `judul` VARCHAR(100) NULL, 
    PRIMARY KEY (`id`)
) ENGINE = InnoDB;



CREATE TABLE IF NOT EXISTS `perpustakaan`.`dipinjam` 
( 
    `peminjaman_id` INT NOT NULL, 
    `buku_id` INT NOT NULL, 
    `hari` INT(2) NOT NULL, 
    PRIMARY KEY (`peminjaman_id`, `buku_id`), 
    INDEX `fk_peminjaman_has_buku_buku1_idx` (`buku_id` ASC), 
    INDEX `fk_peminjaman_has_buku_peminjaman_idx` (`peminjaman_id` ASC), 
    CONSTRAINT `fk_peminjaman_has_buku_peminjaman` FOREIGN KEY (`peminjaman_id`) 
        REFERENCES `perpustakaan`.`peminjaman` (`id`) ON DELETE CASCADE ON UPDATE CASCADE, 
    CONSTRAINT `fk_peminjaman_has_buku_buku1` FOREIGN KEY (`buku_id`) 
        REFERENCES `perpustakaan`.`buku` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB

INSERT INTO `buku` (`id`, `judul`) VALUES
    (1, 'Filosofi Teras'),
    (2, 'Atomic Habits'),
    (3, 'Bumi Manusia'),
    (4, 'Sapiens: Riwayat Singkat Umat Manusia'),
    (5, 'The Lord of the Rings: Fellowship of the Ring');

INSERT INTO `peminjaman` (`id`, `tanggal`) VALUES
    (101, '2025-11-01'),
    (102, '2025-11-05'),
    (103, '2025-11-10');

INSERT INTO `dipinjam` (`peminjaman_id`, `buku_id`, `hari`) VALUES
    (101, 1, 7),
    (101, 3, 7),
    (102, 2, 5),
    (103, 4, 10);
