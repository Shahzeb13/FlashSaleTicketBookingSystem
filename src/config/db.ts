import {Pool} from "pg";

export function exportPool(){
    const pool = new Pool({
        host : process.env.db_host,
        port: Number(process.env.db_port),
        user : process.env.db_user,
        password: process.env.db_password,
        database: process.env.database,
        max: 10 
        

    })
    return pool;
}


