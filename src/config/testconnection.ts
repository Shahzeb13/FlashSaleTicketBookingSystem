import "dotenv/config";
import {exportPool} from "./db.js";

const pool = exportPool();

async function testDBConnection(){
    const response = await pool.query('SELECT NOW()');
    console.log(response);
    console.log(response.rows);
}


testDBConnection();