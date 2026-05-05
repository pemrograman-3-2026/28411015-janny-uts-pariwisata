import bcrypt from 'bcrypt'
import { prisma } from '../lib/prisma.js'

// REGISTER
export const register = async (req, res) => {
    try {
        const { nama, email, password, no_hp, alamat } = req.body

        // cek email
        const isEmailExist = await prisma.user.findUnique({
            where: { email }
        })

        if (isEmailExist) {
            return res.status(400).json({
                message: 'Email already exist'
            })
        }

        // hash password
        const hashPassword = bcrypt.hashSync(password, 12)

        // simpan
        await prisma.user.create({
            data: {
                nama,
                email,
                password: hashPassword,
                no_hp,
                alamat
            }
        })

        res.json({
            message: 'Register Successfully'
        })

    } catch (error) {
        res.status(500).json({
            message: error.message
        })
    }
}


// LOGIN
export const login = async (req, res) => {
    try {
        const { email, password } = req.body

        const user = await prisma.user.findUnique({
            where: { email }
        })

        if (!user) {
            return res.status(404).json({
                message: 'Email not found'
            })
        }

        const isMatch = bcrypt.compareSync(password, user.password)

        if (!isMatch) {
            return res.status(401).json({
                message: 'Incorrect Password'
            })
        }

        res.json({
            message: 'Login Successfully',
            data: {
                id_user: user.id_user,
                nama: user.nama,
                email: user.email,
                role: user.role,
                no_hp: user.no_hp
            }
        })

    } catch (error) {
        res.status(500).json({
            message: error.message
        })
    }
}