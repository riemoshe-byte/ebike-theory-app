import { supabase } from './supabase';

export async function ensureAuthenticated() {
  try {
    const { data: { session } } = await supabase.auth.getSession();

    if (!session) {
      const { data, error } = await supabase.auth.signInAnonymously();

      if (error) {
        console.error('Error signing in anonymously:', error);
        throw error;
      }

      console.log('Created anonymous user:', data.user?.id);
      return data.user;
    }

    return session.user;
  } catch (error) {
    console.error('Error ensuring authentication:', error);
    throw error;
  }
}

export async function getCurrentUserId(): Promise<string | null> {
  try {
    const { data: { session } } = await supabase.auth.getSession();
    return session?.user?.id || null;
  } catch (error) {
    console.error('Error getting current user ID:', error);
    return null;
  }
}
