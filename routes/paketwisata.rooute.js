import express from 'express'
import {
    createPaket,
    getPaket,
    getPaketById,
    updatePaket,
    deletePaket
} from '../controllers/paketwisata.controller.js'

const router = express.Router()

router.post('/', createPaket)
router.get('/', getPaket)
router.get('/:id', getPaketById)
router.put('/:id', updatePaket)
router.delete('/:id', deletePaket)

export default router