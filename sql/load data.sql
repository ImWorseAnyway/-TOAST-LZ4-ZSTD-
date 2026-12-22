INSERT INTO test_json_pglz (data) SELECT jsonb_build_object('id', g, 'name', 'user_' || g, 'description', repeat('Lorem ipsum dolor sit amet, consectetur adipiscing elit. ', 1000), 'tags', jsonb_build_array('tag1','tag2','tag3')) FROM generate_series(1, 10000) g;
INSERT INTO test_json_lz4 (data) SELECT data FROM test_json_pglz;

INSERT INTO test_text_pglz (data) SELECT repeat('<tag>Some content here</tag>', 1000) || g::text FROM generate_series(1, 10000) g;
INSERT INTO test_text_lz4 (data) SELECT data FROM test_text_pglz;

INSERT INTO test_b64_pglz (data) SELECT string_agg(encode(gen_random_bytes(1024), 'base64'), '') FROM generate_series(1, 10000) r(n) CROSS JOIN generate_series(1, 32) c(k) GROUP BY r.n;
INSERT INTO test_b64_lz4 (data) SELECT data FROM test_b64_pglz;
