import { prisma } from '../lib/prisma.js'

// CREATE
export const createPaket = async (req, res) => {
    const data = await prisma.paket_wisata.create({
        data: req.body
    })
    res.json(data)
}

// READ ALL
export const getPaket = async (req, res) => {
    const data = await prisma.paket_wisata.findMany()
    res.json(data)
}

// READ BY ID
export const getPaketById = async (req, res) => {
    const id = parseInt(req.params.id)

    const data = await prisma.paket_wisata.findUnique({
        where: { id_paket: id }
    })

    res.json(data)
}

// UPDATE
export const updatePaket = async (req, res) => {
    const id = parseInt(req.params.id)

    const data = await prisma.paket_wisata.update({
        where: { id_paket: id },
        data: req.body
    })

    res.json(data)
}

// DELETE
export const deletePaket = async (req, res) => {
    const id = parseInt(req.params.id)

    await prisma.paket_wisata.delete({
        where: { id_paket: id }
    })

    res.json({ message: 'Paket deleted' })
}