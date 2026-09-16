import {env} from 'cloudflare:workers';
export function db(){if(!env.DB)throw Error('Banco indisponível');return env.DB;}
