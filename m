Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470342;
	b=VFiJXV0e6uHY++WknlF3T+NhTLUodLmSqtVenOZaM4sCj7kHqKj18oKXMF0tH3k7ui70
	 DRRiWxByJzUJHvZE8GiQidHLbp0YabSlXOlwQup0dNzX1v6+ME9UGOZELlOEB8EQIdGcq
	 n0GONMT6Vc6nueVn1l7NKrqZWzwGxDgjeTGa6SjJWRAApDJeYP4HvkppIbQxIubIYsfEU
	 Z4DkzGMek65cEYX5GtmI2KowQ8F64tBODRjA/hBi/n3DYXGmnDKWzsf2cipI9EQFRtXuh
	 MgwdNTE3C/S9CDCTPZ2jw4X7VLvPF0LsKqAaOl+8we1EK/BhySsjl5+vNaI1IpP4R6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eFHwm8/io6Dcoa/Ml5A987nIhp4SFZ78zPmftc8vAB0=;
	b=WnwpUuZAjmfMbqMYCDqSLLoSHESMULB5mwkp/wQaCfX8reGUH9ZW25f/b9yNNeuJda8s
	 Ta+Et2IIToRAaR7uSxGO5HnwinGrD40D1hIES88dYE074WPXmsmLsTsOKAzZQ6fKhuD+I
	 IxB8Ut2TPVUcw9+mysosyiGD7ngTIxHq9JphbnQhc/q8RNA+PPGOGXwyMn56CxiGSqvq6
	 wNAMaUhSSYfmSpE/Cz894BBCytSWrYTtYFyewT/0rzkD3xF1/aAdqY6CuIxNByHhl5Hmd
	 4tsQavEOJsah17ISdc5vvqF+zjz8USkLR0zgpdIIKBWjUPoRRXx8zHvwOZDak/uKjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDPUrgC5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94278606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94278606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDPUrgC5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f151f8c807so2701612f8f.3
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798470340; x=1799075140; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFHwm8/io6Dcoa/Ml5A987nIhp4SFZ78zPmftc8vAB0=;
        b=hDPUrgC5ytBfbpJqusNUq0+Wdh4Eq2URQAk5g4k2QmftOefqTglrtm3uL+f6q62qVb
         G1XmjO3OFSMbMzRM0L86mnlBTMnx+vKn79CSr3edX5EKcawYnWAiuPpAivLMmM7Cdb5U
         uAAhHK3HdGDdFXebv2RwCSuPkgM9Fh5HeT0uM2wQfx63Oico6z88zhzYa8bzGxPuJvUt
         RuDhHdCOg+xsofQmxSpk9jPnanLw5UXSUegZ4SLjzPQf+hF7fCFiVQbDGA+A8evop5WW
         87AWo1KttcEH0xfdHI5Vz6zXW4TWpACX5aI7FCoIBo1QL6rGQwLg4CFljqxNyiUfZWY2
         gptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798470340; x=1799075140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFHwm8/io6Dcoa/Ml5A987nIhp4SFZ78zPmftc8vAB0=;
        b=cvDUTy+FztL6uXwe/1XraauC8boxoelXTH5KO104kQlTr5ld1eK3VTv2bUVuHBweGV
         Od8AR4VrLXl2KJcN4BHO+vGJk4vCE+zMKxt9jUlqQCBvex8jclIlSpidjKLu4qZS2OnE
         jhEYmWwA7b+9uLMz6uSGp+T66OsfO4Mc/QJhcUCEVZBMXJYU8E/7mUMC2A9ysBn/J4oT
         lNpWHd4ZLgtyRccyp7wo5JzRym96ikaaHwyBtXEjWp0px12itSpHFwlMK6UZDslzPna4
         QDKSvtxDAjr/X5F6SgJ1SBCNsi+XldvaNPN645hxUrzT9vIPsGhRwojGiXwjEWNaxUlZ
         sNJg==
X-Forwarded-Encrypted: i=1; AL+hErGY9KBoTECsX758yA0LW13SuIsrC70dABiFXefJa7B9W4HABEbawwmHxCD8pafXzVO/beXkzl0gkA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQ/d2xZX/c3dBnKgqlVYhpIinaNLzR2glQd7W1lQiJd0dlYXMj
	84lUYFKZYMvGnpsVOKMcJ4GlTC5ZNqrTjMiPFAtCoyWcemwbTftTJbJZ
X-Gm-Gg: AZFdTZe05k0v7ZFQPJTfXm6VJa8yWwf7POjC6y4G/chAS+AGYxO20+ae1YX3ftxhx9s
	AzaAgULsyyVRdnIAtaN/aaRE7IFsRQslmLl5EXKkCB6Sh6lKxTKVPUF7LQIza++bFkVvqMHA9gu
	dFD3X6dAdscqR9UeML/4ouVnLSz5meBXL8yPcfRhHPp9tDMi1wUybRK0ilx8eff4apoTosrq/yF
	meYfXKsQ6U8KOj8Qiw4viCYbmu8H6DsR8103+ing4tH6TXUDru9cyJFDuY2Zjxy+9yPWp8GPvJC
	j6Vk/DpFZjQyEwWrD3UUEeuQkZ3AinnmvMGFPu02YdM29VMvTk+wy4Mkb6KQgS14XaeA6OOnA0K
	cusddewzuRcHisUyzMPP7GEcaKpKMyi+isCyozvasHMAA1tg/t6dsOjtNjTpscltNXrdRt1GNPV
	lsvflWIwMGWl+nZC1AP7d8p4q04Ebu2vKwHnaHddcDzSox2fCwR8HYLvXqQCn0FvdJVkYDeiH+N
	96vQp2mvUkDkdjiJV/l8EzSekOTAu16+5VJAFN9QLKWhSOLTlhG84bWXWV08jw1U5ZqXwhX/+xB
	u22beDpaVuM9TO1f7fkLegHhuHgAWnPmegSZwxCunEcmju0rzM15QrES
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id 5b1f17b1804b1-4bf3cc1a675mr5209425e9.11.1798470339571;
        Mon, 28 Dec 2026 07:05:39 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:21cd:def0:a01d:d2aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28951796f8f.3.2026.12.28.07.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:05:38 -0800 (PST)
From: luca.boccassi@gmail.com
To: linux-kernel@vger.kernel.org
Cc: keyrings@vger.kernel.org,
	brauner@kernel.org,
	dm-devel@lists.linux.dev,
	Luca Boccassi <luca.boccassi@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] dm-verity: keep restricted keyrings across module reloads
Date: Mon, 28 Dec 2026 15:05:10 +0000
Message-ID: <20261228150513.1104721-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luca Boccassi <luca.boccassi@gmail.com>

Unloading dm-verity revokes its keyring even after userspace has
sealed it. Reloading with keyring_unsealed=1 then creates a new open
keyring, losing the original keys and the restriction, which
defeats the point of the one-way sealing.

Keep the owning reference in the built-in keys subsystem. Withdraw
KEY_SPEC_DM_VERITY_KEYRING on unload, but keep a restricted ring, even
an empty one, and publish the same ring on the next load.
Make ensure that there cannot be a race between sealing the keyring and
unloading the module (which revokes it).

Fixes: 033724b1c627 ("dm-verity: add dm-verity keyring")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |  10 +-
 drivers/md/dm-verity-verify-sig.c             |  24 +---
 include/linux/key.h                           |   3 +-
 security/keys/internal.h                      |   1 +
 security/keys/key.c                           |  16 ++-
 security/keys/keyring.c                       |   7 +-
 security/keys/process_keys.c                  |  75 ++++++++--
 .../dm-verity/test-dm-verity-keyring.sh       | 130 ++++++++++--------
 8 files changed, 164 insertions(+), 102 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d5..6a8da24acaabd 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1402,11 +1402,11 @@ Kernel parameters
 			Documentation/admin-guide/hw-vuln/reg-file-data-sampling.rst
 
 	dm_verity.keyring_unsealed=
-			[KNL] When set to 1, leave the dm-verity keyring
-			unsealed after initialization so userspace can
-			provision keys. Once the keyring is restricted
-			it becomes active and is searched during signature
-			verification.
+			[KNL] When set to 1, leave a newly created dm-verity
+			keyring unsealed so userspace can provision keys. Once
+			restricted, it is searched during signature verification.
+			Unloading the dm_verity module drops an unrestricted
+			keyring, but a restricted keyring survives module reloads.
 
 	driver_async_probe=  [KNL]
 			List of driver names to be probed asynchronously. *
diff --git a/drivers/md/dm-verity-verify-sig.c b/drivers/md/dm-verity-verify-sig.c
index bd5143aae4fa9..1347498e9e60a 100644
--- a/drivers/md/dm-verity-verify-sig.c
+++ b/drivers/md/dm-verity-verify-sig.c
@@ -19,7 +19,7 @@ static struct key *dm_verity_keyring;
 
 static bool dm_verity_keyring_unsealed __ro_after_init;
 module_param_named(keyring_unsealed, dm_verity_keyring_unsealed, bool, 0444);
-MODULE_PARM_DESC(keyring_unsealed, "Leave the dm-verity keyring unsealed");
+MODULE_PARM_DESC(keyring_unsealed, "Leave a newly created dm-verity keyring unsealed");
 
 static bool require_signatures = IS_ENABLED(CONFIG_DM_VERITY_VERIFY_ROOTHASH_SIG_FORCE);
 module_param(require_signatures, bool_enable_only, 0444);
@@ -173,30 +173,14 @@ void verity_verify_sig_opts_cleanup(struct dm_verity_sig_opts *sig_opts)
 
 int __init dm_verity_verify_sig_init(void)
 {
-	dm_verity_keyring = keyring_alloc(".dm-verity",
-					  GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
-					  current_cred(),
-					  KEY_POS_SEARCH |
-					  KEY_USR_VIEW | KEY_USR_READ |
-					  KEY_USR_WRITE | KEY_USR_SEARCH |
-					  KEY_USR_SETATTR,
-					  KEY_ALLOC_NOT_IN_QUOTA,
-					  NULL, NULL);
+	dm_verity_keyring = key_register_dm_verity_keyring(dm_verity_keyring_unsealed);
 	if (IS_ERR(dm_verity_keyring))
-		panic("dm-verity can't allocate keyring\n");
-
-	if (!dm_verity_keyring_unsealed &&
-	    keyring_restrict(make_key_ref(dm_verity_keyring, true), NULL, NULL))
-		panic("dm-verity can't seal keyring\n");
-
-	key_register_dm_verity_keyring(dm_verity_keyring);
+		panic("dm-verity can't initialize keyring: %pe\n", dm_verity_keyring);
 
 	return 0;
 }
 
 void dm_verity_verify_sig_exit(void)
 {
-	key_register_dm_verity_keyring(NULL);
-	key_revoke(dm_verity_keyring);
-	key_put(dm_verity_keyring);
+	key_unregister_dm_verity_keyring();
 }
diff --git a/include/linux/key.h b/include/linux/key.h
index 0d2d64e10f7ba..7082a841244fd 100644
--- a/include/linux/key.h
+++ b/include/linux/key.h
@@ -434,7 +434,8 @@ extern int keyring_restrict(key_ref_t keyring, const char *type,
 			    const char *restriction);
 
 extern void key_register_bpf_keyring(struct key *keyring);
-extern void key_register_dm_verity_keyring(struct key *keyring);
+struct key *key_register_dm_verity_keyring(bool unsealed);
+void key_unregister_dm_verity_keyring(void);
 extern void key_register_fs_verity_keyring(struct key *keyring);
 
 extern struct key *key_lookup(key_serial_t id);
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b80702270..47cb404324b0c 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -175,6 +175,7 @@ extern unsigned key_gc_delay;
 extern void keyring_gc(struct key *keyring, time64_t limit);
 extern void keyring_restriction_gc(struct key *keyring,
 				   struct key_type *dead_type);
+void key_revoke_locked(struct key *key);
 void key_set_expiry(struct key *key, time64_t expiry);
 extern void key_schedule_gc(time64_t gc_at);
 extern void key_schedule_gc_links(void);
diff --git a/security/keys/key.c b/security/keys/key.c
index c08082443418e..c775c2f86e1de 100644
--- a/security/keys/key.c
+++ b/security/keys/key.c
@@ -1219,8 +1219,6 @@ EXPORT_SYMBOL(key_update);
  */
 void key_revoke(struct key *key)
 {
-	time64_t time;
-
 	key_check(key);
 
 	/* make sure no one's trying to change or use the key when we mark it
@@ -1229,6 +1227,17 @@ void key_revoke(struct key *key)
 	 *   instantiated
 	 */
 	down_write_nested(&key->sem, 1);
+	key_revoke_locked(key);
+	up_write(&key->sem);
+}
+EXPORT_SYMBOL(key_revoke);
+
+void key_revoke_locked(struct key *key)
+{
+	time64_t time;
+
+	lockdep_assert_held_write(&key->sem);
+
 	if (!test_and_set_bit(KEY_FLAG_REVOKED, &key->flags)) {
 		notify_key(key, NOTIFY_KEY_REVOKED, 0);
 		if (key->type->revoke)
@@ -1241,10 +1250,7 @@ void key_revoke(struct key *key)
 			key_schedule_gc(key->revoked_at + key_gc_delay);
 		}
 	}
-
-	up_write(&key->sem);
 }
-EXPORT_SYMBOL(key_revoke);
 
 /**
  * key_invalidate - Invalidate a key.
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae4d71..a4b38d5071c40 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -894,7 +894,8 @@ static bool keyring_detect_restriction_cycle(const struct key *dest_keyring,
  *
  * Look up a keyring and apply a restriction to it.  The restriction is managed
  * by the specific key type, but can be configured by the options specified in
- * the restriction string.
+ * the restriction string. If the keyring was revoked before the restriction
+ * could be installed, return -EKEYREVOKED.
  */
 int keyring_restrict(key_ref_t keyring_ref, const char *type,
 		     const char *restriction)
@@ -934,7 +935,9 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 	down_write(&keyring->sem);
 	down_write(&keyring_serialise_restrict_sem);
 
-	if (keyring->restrict_link) {
+	if (test_bit(KEY_FLAG_REVOKED, &keyring->flags)) {
+		ret = -EKEYREVOKED;
+	} else if (keyring->restrict_link) {
 		ret = -EEXIST;
 	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
 		ret = -EDEADLK;
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d47ca..8d4394f0b6940 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -25,8 +25,9 @@ static DEFINE_MUTEX(key_session_mutex);
 /* BPF keyring reachable through KEY_SPEC_BPF_KEYRING */
 static struct key *bpf_keyring __ro_after_init;
 
-/* dm-verity keyring reachable through KEY_SPEC_DM_VERITY_KEYRING */
+/* Only publish the dm-verity keyring while the target is registered. */
 static struct key *dm_verity_keyring;
+static bool dm_verity_keyring_registered;
 static DEFINE_SPINLOCK(dm_verity_keyring_lock);
 
 /* fs-verity keyring reachable through KEY_SPEC_FS_VERITY_KEYRING */
@@ -589,23 +590,71 @@ void key_register_bpf_keyring(struct key *keyring)
 }
 
 /**
- * key_register_dm_verity_keyring - Publish the keyring for KEY_SPEC_DM_VERITY_KEYRING
- * @keyring: The keyring to publish, or NULL to withdraw it
+ * key_register_dm_verity_keyring - Get and publish the dm-verity keyring
+ * @unsealed: Leave a newly allocated keyring open for provisioning.
  *
- * Make @keyring reachable by userspace through the KEY_SPEC_DM_VERITY_KEYRING
- * special key ID, so that provisioning it does not require scraping its
- * serial out of /proc/keys first. dm-verity can be unloaded as a module
- * and the keyring deregistered, as such serialize access with
- * dm_verity_keyring_lock.
+ * Module init and exit serialize registration and withdrawal. A restricted
+ * keyring survives module unload and must not be replaced on reload, otherwise
+ * the sealing can be reset at will and is no longer one-way.
+ *
+ * Return: A borrowed pointer valid until key_unregister_dm_verity_keyring(),
+ * or an ERR_PTR() on failure.
  */
-void key_register_dm_verity_keyring(struct key *keyring)
+struct key *key_register_dm_verity_keyring(bool unsealed)
 {
-	spin_lock(&dm_verity_keyring_lock);
+	struct key *keyring = dm_verity_keyring;
+	int ret;
+
+	if (!keyring) {
+		keyring = keyring_alloc(".dm-verity", GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
+					current_cred(), KEY_POS_SEARCH |
+					KEY_USR_VIEW | KEY_USR_READ | KEY_USR_WRITE |
+					KEY_USR_SEARCH | KEY_USR_SETATTR,
+					KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
+		if (IS_ERR(keyring))
+			return keyring;
+
+		if (!unsealed) {
+			ret = keyring_restrict(make_key_ref(keyring, true), NULL, NULL);
+			if (ret) {
+				key_revoke(keyring);
+				key_put(keyring);
+				return ERR_PTR(ret);
+			}
+		}
+	}
+
+	guard(spinlock)(&dm_verity_keyring_lock);
 	dm_verity_keyring = keyring;
-	spin_unlock(&dm_verity_keyring_lock);
+	dm_verity_keyring_registered = true;
+	return keyring;
 }
 EXPORT_SYMBOL_GPL(key_register_dm_verity_keyring);
 
+/**
+ * key_unregister_dm_verity_keyring - Withdraw KEY_SPEC_DM_VERITY_KEYRING
+ *
+ * Keep the reference to a restricted ring for the next module load.
+ */
+void key_unregister_dm_verity_keyring(void)
+{
+	struct key *keyring = dm_verity_keyring;
+
+	/* Don't let keyring_restrict() succeed between the check and revocation. */
+	scoped_guard(rwsem_write, &keyring->sem) {
+		scoped_guard(spinlock, &dm_verity_keyring_lock) {
+			dm_verity_keyring_registered = false;
+			if (keyring->restrict_link)
+				return;
+			dm_verity_keyring = NULL;
+		}
+		key_revoke_locked(keyring);
+	}
+
+	key_put(keyring);
+}
+EXPORT_SYMBOL_GPL(key_unregister_dm_verity_keyring);
+
 /**
  * key_register_fs_verity_keyring - Publish the keyring for KEY_SPEC_FS_VERITY_KEYRING
  * @keyring: The keyring to publish
@@ -786,9 +835,7 @@ key_ref_t lookup_user_key(key_serial_t id, unsigned long lflags,
 
 	case KEY_SPEC_DM_VERITY_KEYRING:
 		spin_lock(&dm_verity_keyring_lock);
-		key = dm_verity_keyring;
-		if (key)
-			__key_get(key);
+		key = dm_verity_keyring_registered ? key_get(dm_verity_keyring) : NULL;
 		spin_unlock(&dm_verity_keyring_lock);
 		if (!key)
 			goto error;
diff --git a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
index 792449d356cf5..f7fe996d9193a 100755
--- a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
+++ b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
@@ -3,15 +3,15 @@
 #
 # Test script for dm-verity keyring functionality
 #
-# This script has two modes depending on kernel configuration:
+# Run each mode on a fresh boot. A sealed ring survives module reloads.
 #
-# 1. keyring_unsealed=1 AND require_signatures=1:
+# 1. Default: keyring_unsealed=1 AND require_signatures=1:
 #    - Upload a test key to the .dm-verity keyring
 #    - Seal the keyring
 #    - Create a dm-verity device with a signed root hash
 #    - Verify signature verification works
 #
-# 2. keyring_unsealed=0 (default) OR require_signatures=0:
+# 2. Pass "sealed" to test the default sealed, empty keyring:
 #    - Verify the keyring is already sealed (if unsealed=0)
 #    - Verify keys cannot be added to a sealed keyring
 #    - Verify the keyring is inactive (not used for verification)
@@ -29,6 +29,7 @@ DATA_DEV=""
 HASH_DEV=""
 DM_NAME="verity-test-$$"
 CLEANUP_DONE=0
+DM_VERITY_LOADED=0
 
 # Module parameters (detected at runtime)
 KEYRING_UNSEALED=""
@@ -89,6 +90,8 @@ cleanup() {
     if [ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ]; then
         rm -rf "$WORK_DIR"
     fi
+
+    unload_dm_verity_module
 }
 
 trap cleanup EXIT
@@ -102,9 +105,11 @@ find_dm_verity_keyring() {
     # The .dm-verity keyring is not linked to user-accessible keyrings,
     # so we need to find it via /proc/keys
     local serial_hex
-    serial_hex=$(awk '/\.dm-verity/ {print $1}' /proc/keys 2>/dev/null)
+    serial_hex=$(awk '
+        $8 == "keyring" && $9 == ".dm-verity:" && $2 !~ /[RDi]/ { print $1 }
+    ' /proc/keys)
 
-    if [ -z "$serial_hex" ]; then
+    if [[ ! $serial_hex =~ ^[[:xdigit:]]+$ ]]; then
         return 1
     fi
 
@@ -132,7 +137,7 @@ check_requirements() {
     fi
 
     # Check for required tools
-    for cmd in openssl veritysetup keyctl losetup dmsetup dd awk; do
+    for cmd in openssl veritysetup keyctl losetup dmsetup rmmod dd awk; do
         if ! command -v "$cmd" &>/dev/null; then
             die "Required command not found: $cmd"
         fi
@@ -148,23 +153,30 @@ check_requirements() {
     log_info "Using OpenSSL for PKCS#7 signatures"
 }
 
+unload_dm_verity_module() {
+    if [ "$DM_VERITY_LOADED" -eq 0 ]; then
+        return 0
+    fi
+
+    log_info "Unloading dm-verity module..."
+    rmmod dm_verity || die "Failed to unload dm-verity module (may be in use)"
+    DM_VERITY_LOADED=0
+    if keyctl rdescribe -10 &>/dev/null; then
+        die "KEY_SPEC_DM_VERITY_KEYRING still resolves after unload"
+    fi
+}
+
 load_dm_verity_module() {
     local keyring_unsealed="${1:-0}"
     local require_signatures="${2:-0}"
 
+    unload_dm_verity_module
+
     log_info "Loading dm-verity module with keyring_unsealed=$keyring_unsealed require_signatures=$require_signatures"
-
-    # Unload if already loaded
-    if lsmod | grep -q '^dm_verity'; then
-        log_info "Unloading existing dm-verity module..."
-        modprobe -r dm-verity 2>/dev/null || \
-            die "Failed to unload dm-verity module (may be in use)"
-        sleep 1
-    fi
-
-    # Load with specified parameters
-    modprobe dm-verity keyring_unsealed="$keyring_unsealed" require_signatures="$require_signatures" || \
+    modprobe --first-time dm-verity keyring_unsealed="$keyring_unsealed" \
+        require_signatures="$require_signatures" || \
         die "Failed to load dm-verity module"
+    DM_VERITY_LOADED=1
 
     # Wait for keyring to be created (poll with timeout)
     local keyring_id=""
@@ -180,6 +192,7 @@ load_dm_verity_module() {
     fi
 
     log_info "Found .dm-verity keyring: $keyring_id"
+    keyctl rdescribe -10 >/dev/null || die "KEY_SPEC_DM_VERITY_KEYRING not registered"
     echo "$keyring_id" > "$WORK_DIR/keyring_id"
 
     # Read and display module parameters
@@ -191,24 +204,6 @@ load_dm_verity_module() {
     log_info "  require_signatures=$REQUIRE_SIGNATURES"
 }
 
-unload_dm_verity_module() {
-    log_info "Unloading dm-verity module..."
-
-    # Clean up any dm-verity devices first
-    local dm_dev
-    while read -r dm_dev _; do
-        [ -n "$dm_dev" ] || continue
-        log_info "Removing dm-verity device: $dm_dev"
-        dmsetup remove "$dm_dev" 2>/dev/null || true
-    done < <(dmsetup ls --target verity 2>/dev/null)
-
-    if lsmod | grep -q '^dm_verity'; then
-        modprobe -r dm-verity 2>/dev/null || \
-            log_warn "Failed to unload dm-verity module"
-        sleep 1
-    fi
-}
-
 generate_keys() {
     log_info "Generating signing key pair..."
 
@@ -781,17 +776,9 @@ test_keyring_inactive_when_empty() {
     return 0
 }
 
-main() {
+test_provisioning() {
     local rc=0
-
-    log_info "=== dm-verity keyring test ==="
-    log_info ""
-
-    # Create work directory
-    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
-    log_info "Work directory: $WORK_DIR"
-
-    check_requirements
+    local old_id
 
     #
     # Test 1: UNSEALED keyring mode (keyring_unsealed=1)
@@ -803,6 +790,10 @@ main() {
     log_info ""
 
     load_dm_verity_module 1 1  # keyring_unsealed=1, require_signatures=1
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" != "$old_id" ] || die "Unsealed keyring retained"
+    log_pass "Unsealed keyring discarded on unload"
     show_keyring_status
 
     log_info ""
@@ -822,16 +813,11 @@ main() {
         rc=1
     fi
 
-    # Clean up devices before reloading module
-    deactivate_verity_device
-    if [ -n "$DATA_DEV" ] && [[ "$DATA_DEV" == /dev/loop* ]]; then
-        losetup -d "$DATA_DEV" 2>/dev/null || true
-        DATA_DEV=""
-    fi
-    if [ -n "$HASH_DEV" ] && [[ "$HASH_DEV" == /dev/loop* ]]; then
-        losetup -d "$HASH_DEV" 2>/dev/null || true
-        HASH_DEV=""
-    fi
+    return $rc
+}
+
+test_sealed_empty() {
+    local rc=0 keys
 
     #
     # Test 2: SEALED keyring mode (keyring_unsealed=0, default)
@@ -843,6 +829,8 @@ main() {
     log_info ""
 
     load_dm_verity_module 0 0  # keyring_unsealed=0, require_signatures=0
+    keys=$(keyctl rlist -10) || die "Failed to read .dm-verity keyring"
+    [ -z "$keys" ] || die "New .dm-verity keyring is not empty"
     show_keyring_status
 
     log_info ""
@@ -855,6 +843,38 @@ main() {
         rc=1
     fi
 
+    return $rc
+}
+
+main() {
+    local rc=0 old_id keys reloaded
+
+    log_info "=== dm-verity keyring test ==="
+    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
+    log_info "Work directory: $WORK_DIR"
+    check_requirements
+
+    if [ -d /sys/module/dm_verity ] || find_dm_verity_keyring >/dev/null; then
+        log_skip "Existing dm-verity module or keyring; need a fresh boot"
+        return 4
+    fi
+
+    case "${1:-}" in
+        "") test_provisioning || rc=1 ;;
+        sealed) test_sealed_empty || rc=1 ;;
+        *) die "Usage: $0 [sealed]" ;;
+    esac
+
+    deactivate_verity_device
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    keys=$(keyctl rlist -10) || die "Failed to read sealed keyring"
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" = "$old_id" ] || die "Sealed keyring replaced"
+    reloaded=$(keyctl rlist -10) || die "Failed to read reloaded keyring"
+    [ "$reloaded" = "$keys" ] || die "Sealed keyring contents changed"
+    log_pass "Sealed keyring and its contents survived module reload"
+    test_sealed_keyring_rejects_keys || rc=1
+
     #
     # Summary
     #
-- 
2.98.0

