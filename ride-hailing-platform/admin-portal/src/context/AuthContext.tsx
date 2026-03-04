'use client';
import React, { createContext, useContext, useState } from 'react';

type AuthContextType = { token: string | null; login: (token: string) => void; logout: () => void };
const AuthContext = createContext<AuthContextType>({ token: null, login: () => {}, logout: () => {} });

export const AuthProvider = ({ children }: { children: React.ReactNode }) => {
  const [token, setToken] = useState<string | null>(null);
  const login = (nextToken: string) => { localStorage.setItem('token', nextToken); setToken(nextToken); };
  const logout = () => { localStorage.removeItem('token'); setToken(null); };
  return <AuthContext.Provider value={{ token, login, logout }}>{children}</AuthContext.Provider>;
};

export const useAuth = () => useContext(AuthContext);
