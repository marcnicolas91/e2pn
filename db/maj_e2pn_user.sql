ALTER TABLE user
	 ADD COLUMN fs_uniquifier CHAR(255);
ALTER TABLE user
	 ADD COLUMN last_login_at DATETIME;
ALTER TABLE user
	 ADD COLUMN current_login_at DATETIME;
ALTER TABLE user
	 ADD COLUMN last_login_ip VARCHAR(100);
ALTER TABLE user
	 ADD COLUMN current_login_ip VARCHAR(100);
ALTER TABLE user
	 ADD COLUMN login_count INTEGER;
ALTER TABLE user
	 ADD COLUMN confirmed_at DATETIME;
ALTER TABLE user
	 ADD COLUMN tf_primary_method VARCHAR;
ALTER TABLE user
	 ADD COLUMN tf_totp_secret VARCHAR(255);
ALTER TABLE user
	 ADD COLUMN tf_phone_number VARCHAR(128);
ALTER TABLE user
	 ADD COLUMN create_datetime DATETIME;
ALTER TABLE user
	 ADD COLUMN update_datetime DATETIME;
ALTER TABLE user
	 ADD COLUMN us_totp_secrets VARCHAR;
ALTER TABLE user
	 ADD COLUMN us_phone_number VARCHAR(64);

UPDATE user
SET fs_uniquifier = "37b45fa7a91b4506948a54527d2c2121"
WHERE user.username = "antoine";

UPDATE user
SET fs_uniquifier = "37b45fa7a91b4506948a54527d2c2123"
WHERE user.username = "ens";

UPDATE user
SET fs_uniquifier = "37b45fa7a91b4506948a54527d2c214"
WHERE user.username = "admin";


ALTER TABLE Role
	 ADD COLUMN permissions VARCHAR;
ALTER TABLE Role
	 ADD COLUMN update_datetime DATETIME;
