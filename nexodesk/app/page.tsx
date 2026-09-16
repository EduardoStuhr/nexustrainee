import {requireChatGPTUser} from './chatgpt-auth';
import Desk from './desk';
export const dynamic='force-dynamic';
export default async function Home(){await requireChatGPTUser('/');return <Desk/>;}
