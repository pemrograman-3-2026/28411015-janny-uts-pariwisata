import express from 'express'
import UserRoute from './routes/user.route.js'
import paketwisataRoute from './routes/paketwisata.rooute.js'

const app = express()
app.use(express.json())

app.get('/', (req, res) => {
    res.send('HelloWorld!')
})

app.use('/user',UserRoute)
app.use('/paket',paketwisataRoute)

app.listen(3000, () => {
    console.log('server standar')
})