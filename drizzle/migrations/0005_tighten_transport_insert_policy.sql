DROP POLICY IF EXISTS "Public transport response submission" ON public.transport_responses;
CREATE POLICY "Public transport response submission validated" ON public.transport_responses
FOR INSERT TO anon
WITH CHECK (
  (needs_transport = true AND participant_name IS NOT NULL AND char_length(btrim(participant_name)) BETWEEN 3 AND 100)
  OR (needs_transport = false AND (participant_name IS NULL OR char_length(btrim(participant_name)) BETWEEN 3 AND 100))
);