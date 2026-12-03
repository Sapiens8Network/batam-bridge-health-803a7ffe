DO $$
DECLARE r record;
BEGIN
  FOR r IN SELECT * FROM (VALUES
    ('doctors','Doctors readable by staff'),
    ('treatments','Treatments readable by staff'),
    ('hospital_treatment_prices','Prices readable by staff'),
    ('singapore_benchmarks','Benchmarks readable by staff'),
    ('hotels','Hotels readable by staff'),
    ('transport_options','Transport readable by staff'),
    ('ferry_options','Ferries readable by staff'),
    ('hospitals','Reference data readable by staff')) AS t(tbl, pol)
  LOOP
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I', r.pol, r.tbl);
    EXECUTE format('CREATE POLICY %I ON public.%I FOR SELECT TO authenticated USING (public.has_role(auth.uid(), ''admin'') OR public.has_role(auth.uid(), ''hospital_staff'') OR public.has_role(auth.uid(), ''doctor''))', r.pol, r.tbl);
  END LOOP;
END $$;