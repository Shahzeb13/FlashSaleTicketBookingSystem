import "dotenv/config";
import {exportPool} from "./db.js";

const pool = exportPool();

async function testDBConnection(){
    const response = await pool.query('SELECT NOW()');
    console.log(response);
    console.log(response.rows);
}


testDBConnection();

//refactor this ! cause evertime a file improt
// this function. it wil create a new pool!
//turn it into object


//before i refactor this ! i gotta learn what
//creating multiple connections casue