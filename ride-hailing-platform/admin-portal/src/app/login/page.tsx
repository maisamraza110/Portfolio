'use client';
import { useState } from 'react';
import { api } from '../../lib/api';
import { useAuth } from '../../context/AuthContext';
import { useRouter } from 'next/navigation';

export default function LoginPage() {
  const [email, setEmail] = useState('admin@rideshare.com');
  const [password, setPassword] = useState('admin123');
  const { login } = useAuth();
  const router = useRouter();

  const submit = async () => {
    const { data } = await api.post('/auth/login', { email, password });
    login(data.token);
    router.push('/dashboard');
  };

  return <main><h1>Admin Login</h1><input value={email} onChange={(e)=>setEmail(e.target.value)} /><input value={password} onChange={(e)=>setPassword(e.target.value)} /><button onClick={submit}>Login</button></main>;
}
