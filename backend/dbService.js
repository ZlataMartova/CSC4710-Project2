
const bcrypt = require('bcryptjs');
const mysql = require('mysql');

let instance = null; 


const connection = mysql.createConnection({
     host:"localhost",
     user:"root",        
     password:"",
     database:"flooring",
     port:3306
});

connection.connect((err) => {
     if(err){
        console.log(err.message);
     }
     console.log('db ' + connection.state);   
});