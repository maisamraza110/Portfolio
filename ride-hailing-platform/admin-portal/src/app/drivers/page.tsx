'use client';
import { useEffect, useState } from 'react';
import { api } from '../../lib/api';

export default function DriversApprovalPage() {
  const [drivers, setDrivers] = useState<any[]>([]);
  useEffect(() => { api.get('/admin/drivers/pending').then((r) => setDrivers(r.data)).catch(() => setDrivers([{ id: 1, name: 'Driver One' }])); }, []);
  return <main><h1>Drivers Approval</h1>{drivers.map((d) => <div key={d.id}>{d.name}<button>Approve</button><button>Reject</button></div>)}</main>;
}
