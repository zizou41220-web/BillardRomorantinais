-- ==============================================================================
-- Mise à jour Supabase : Colonne 'visible' (booléen) sur la table 'drinks'
-- Empêche la perte de drink_id (NULL) dans les bilans CSV et statistiques
-- Projet : Billard Club Romorantinais
-- Sûr à relancer : n'ajoute que ce qui manque, ne supprime aucune donnée.
-- ==============================================================================

ALTER TABLE public.drinks ADD COLUMN IF NOT EXISTS visible boolean DEFAULT true;
ALTER TABLE public.drinks ADD COLUMN IF NOT EXISTS archived boolean DEFAULT false;

-- S'assurer que les articles existants sans valeur ont visible = true
UPDATE public.drinks SET visible = true WHERE visible IS NULL;

NOTIFY pgrst, 'reload schema';
