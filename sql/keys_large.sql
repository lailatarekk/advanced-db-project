SET maintenance_work_mem = '2GB';
ALTER TABLE cup_matches ADD PRIMARY KEY (mid);
ALTER TABLE played_in   ADD PRIMARY KEY (mid, name);
ANALYZE; 