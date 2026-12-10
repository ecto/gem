-- Enable RLS on api_tokens table
ALTER TABLE public.api_tokens ENABLE ROW LEVEL SECURITY;

-- Enable RLS on cli_device_codes table
ALTER TABLE public.cli_device_codes ENABLE ROW LEVEL SECURITY;

-- Policies for api_tokens table
-- Users can view their own API tokens
CREATE POLICY "Users can view own API tokens"
ON public.api_tokens
FOR SELECT
USING (auth.uid() = user_id);

-- Users can insert their own API tokens
CREATE POLICY "Users can insert own API tokens"
ON public.api_tokens
FOR INSERT
WITH CHECK (auth.uid() = user_id);

-- Users can update their own API tokens
CREATE POLICY "Users can update own API tokens"
ON public.api_tokens
FOR UPDATE
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

-- Users can delete their own API tokens
CREATE POLICY "Users can delete own API tokens"
ON public.api_tokens
FOR DELETE
USING (auth.uid() = user_id);

-- Policies for cli_device_codes table
-- Users can view their own CLI device codes
CREATE POLICY "Users can view own CLI device codes"
ON public.cli_device_codes
FOR SELECT
USING (auth.uid() = user_id);

-- Users can insert their own CLI device codes
CREATE POLICY "Users can insert own CLI device codes"
ON public.cli_device_codes
FOR INSERT
WITH CHECK (auth.uid() = user_id);

-- Users can update their own CLI device codes
CREATE POLICY "Users can update own CLI device codes"
ON public.cli_device_codes
FOR UPDATE
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

-- Users can delete their own CLI device codes
CREATE POLICY "Users can delete own CLI device codes"
ON public.cli_device_codes
FOR DELETE
USING (auth.uid() = user_id);





