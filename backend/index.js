const express = require('express');
const { MongoClient } = require('mongodb');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

// Твоя ссылка (проверь ещё раз пароль и ID кластера, если не заработает)
const uri = "mongodb+srv://roma:P%40ssword123@qazpremliga.nape4pv.mongodb.net/kpl_db?retryWrites=true&w=majority";
const client = new MongoClient(uri);

async function start() {
    try {
        await client.connect();
        console.log("✅ JS Server connected to MongoDB");
        
        const db = client.db('kpl_db');

        // 1. Матчи
        app.get('/matches', async (req, res) => {
            const matches = await db.collection('matches').find().toArray();
            res.json(matches);
        });

        // 2. Команды (Кесте)
        app.get('/teams', async (req, res) => {
            const teams = await db.collection('teams').find().sort({points: -1}).toArray();
            res.json(teams);
        });

        // 3. НОВОСТИ (Добавлено!)
        app.get('/news', async (req, res) => {
            const news = await db.collection('news').find().toArray();
            res.json(news);
        });

        // 4. ИГРОКИ / БОМБАРДИРЫ (Добавлено!)
        app.get('/players', async (req, res) => {
            const players = await db.collection('players').find().sort({goals: -1}).toArray();
            res.json(players);
        });

        app.listen(3000, '0.0.0.0', () => {
            console.log("🚀 Server is running on http://localhost:3000");
        });
    } catch (e) {
        console.error("❌ JS Error:", e);
    }
}

start();