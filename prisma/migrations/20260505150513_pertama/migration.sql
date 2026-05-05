-- CreateTable
CREATE TABLE `detail_transaksi` (
    `id_detail` INTEGER NOT NULL AUTO_INCREMENT,
    `id_transaksi` INTEGER NULL,
    `id_paket` INTEGER NULL,
    `jumlah` INTEGER NULL,
    `subtotal` DECIMAL(10, 2) NULL,

    INDEX `id_paket`(`id_paket`),
    INDEX `id_transaksi`(`id_transaksi`),
    PRIMARY KEY (`id_detail`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `paket_wisata` (
    `id_paket` INTEGER NOT NULL AUTO_INCREMENT,
    `nama_paket` VARCHAR(150) NULL,
    `deskripsi` TEXT NULL,
    `harga` DECIMAL(10, 2) NULL,
    `durasi` VARCHAR(50) NULL,
    `lokasi` VARCHAR(100) NULL,
    `kuota` INTEGER NULL,

    PRIMARY KEY (`id_paket`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `transaksi` (
    `id_transaksi` INTEGER NOT NULL AUTO_INCREMENT,
    `id_user` INTEGER NULL,
    `tanggal_transaksi` DATE NULL,
    `total_harga` DECIMAL(10, 2) NULL,
    `status` ENUM('pending', 'dibayar', 'selesai') NULL DEFAULT 'pending',

    INDEX `id_user`(`id_user`),
    PRIMARY KEY (`id_transaksi`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user` (
    `id_user` INTEGER NOT NULL AUTO_INCREMENT,
    `nama` VARCHAR(100) NULL,
    `email` VARCHAR(100) NULL,
    `password` VARCHAR(255) NULL,
    `no_hp` VARCHAR(15) NULL,
    `alamat` TEXT NULL,
    `role` ENUM('admin', 'customer') NULL DEFAULT 'customer',

    UNIQUE INDEX `email`(`email`),
    PRIMARY KEY (`id_user`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `detail_transaksi` ADD CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi`(`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `detail_transaksi` ADD CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`id_paket`) REFERENCES `paket_wisata`(`id_paket`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `transaksi` ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user`(`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;
