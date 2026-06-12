import axios from 'axios';
const BASEURL = import.meta.env.VITE_API_URL;

//console.log("VITE_API_URL =", import.meta.env.VITE_API_URL);
console.log("BASEURL =", BASEURL);
console.log("Final URL =", `${BASEURL}/customers/login`);
const api = axios.create({
  baseURL: `${BASEURL}`,
  headers: {
    'Content-Type': 'application/json',
  },
});

export default api;
