'use client';
import { LineChart, Line, XAxis, YAxis } from 'recharts';

const data = [{ day: 'Mon', rides: 40 }, { day: 'Tue', rides: 55 }, { day: 'Wed', rides: 67 }];

export default function DashboardPage() {
  return <main><h1>Dashboard</h1><div>Users: 1200</div><div>Drivers: 430</div><div>Active Rides: 97</div><LineChart width={400} height={200} data={data}><XAxis dataKey='day' /><YAxis /><Line dataKey='rides' /></LineChart></main>;
}
