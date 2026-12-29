Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548553;
	b=0ccFLjaB8nY5ZD1Qs3tvxXZ2Ob4477dM84fZrmcIyRAr2TpM6hOjvE//2R+SN1OKtPup
	 vv5nrfpeWhH+QHlglw5Wjx7Vi12o9t9buxROIHW0DUBr9O3bwmuBFwRJTGX46KIIoWOhs
	 cW5Xuqh7zPGzo2CvqEDEu8oy5kI9Dqo5Hk2sW3dLDQSd1H/ChmuEe72uNGDfaZat/4fb9
	 MLSe7bRvG65yJYNf364FUqz0e9P6rDIQhaZWj+MyJD8GQgK8TSmteJ+7kLaaa7QkFIG1m
	 W8d0yC60TsGOAJHHojC4sy42vH/g0XgwHaAg7QDXKDjx43q/DqCnfbCW05PSmSC7ZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EkH1AQ7gg7IWortq6hrky7bPaptCXYuZl+1J5VhlAuI=;
	b=thZZfo7/UsOGEGo4+qcWDvHOihIM3DAlxxvTvHVPWa9iZb9IfOzJTyCyXMe+km1KISBf
	 muGhXBkiAPNzCMQCraWfcw/vaSvk3pZolwAvrE/sFZWgApcuAtlKuPXuqOURu45okieAx
	 4/OmdvEzhBbTTmZqih3S+wGmokVSdOkOgQVNkyuaZ5FjwUpAkSXvtQTKQGprkGfa2WeNq
	 Xl6442Gh7SZIkioCIV9j5DMuzEqjDnCqaRnh9zzQGCsTWSC6CKhoucgdsIoz3VM86Wq9J
	 tQ0+S4fOVq+DJSm5DB+wx6abk1SRIUp2lQ9NLIEeQMgdtKnzTMS3C9JLhGsoOUBKHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0Ht7DKL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3725606A31F
	for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 12:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3725606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0Ht7DKL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3931776f8f.0
        for <dm-devel@lists.linux.dev>; Tue, 29 Dec 2026 04:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548551; x=1799153351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkH1AQ7gg7IWortq6hrky7bPaptCXYuZl+1J5VhlAuI=;
        b=M0Ht7DKL0RtsiSlNHCfexZEoMw8DeQzN6nDam+qkaGKzR53o1jMWYzymqf50e9L3k0
         ArtfLjiTnfpOrmKXBIGESWlg6+M9RaHsum0U+ulbV2niAXYHf1+/6pq/PhOGDa6mFpGJ
         cyouiu2MhgOPh3X431sbriztxY0i4dkv54tYuTEP/JxzEjuN9czx+4tev0473D6bknFl
         YQhaFrIPTrty9F+DqucCr65HpTtb5OCY/7Qek4E85aGPf/wr9kJHapOWG3szPMu97+H0
         +qvl3LYXRs9RTLWvcqpsVP8HeLfRjOk1eKd/P/YMxhn8JC62u76/HUhcI3tbhsIawHXr
         U5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548551; x=1799153351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkH1AQ7gg7IWortq6hrky7bPaptCXYuZl+1J5VhlAuI=;
        b=kRKIaLW4ATw1AYtl2qmiPqKxw4E5HeDFUDNfG/kSyml3RkZrG25rdpuvjKsUgYZn5R
         XWi9PjH9Z8DWAXdy654uAN58JMkK00YcP1m9tDhy23RRirlPbGQE2CXm6Im5SW7qpSaS
         kUkNFeQ0VDpqIaOTV4kJ7KSWFBsQtXeJQzsBSS9VQVTpUK8qneW+oB5vBZ2JAqaPA9TR
         AZ2njeQoHMP6tAb5w6HQKGEKzJOafqi5XsF5/N2yQgJPdKUGFVGbppdXSgTfQS+ORZBV
         4ARVgiryFcLvYTJrQ8jQIyGNtIYNTxv9kQwPgFwwKwH57YE/XisyfWRSctzye2bRXrUt
         v1aw==
X-Forwarded-Encrypted: i=1; AL+hErFJnDcyEg6gq4UjWSTEiXN/Ag7PYkD0KqQ7iBoNm9BEpj4TBv4ANVEKhrRA3GrTl8LwF/G1jLRyLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4ugbtAht7QRRGAGB2xm91GiPrn0abHjqPGcWSBmy50v1J+rvC
	WqeO+/84aa3W6sIp7PM/AdJ9uFZOoVkG9RvJ/hX+PgkGHzwjix1MwZBW
X-Gm-Gg: AZFdTZdd5pcPBkWtWXBqFSDVcs44Ke4yRqZoNApT+1I5Jx5O8PZeIgOR3Fnk9/m41hY
	kvWDaKKNdgLygPtV5lsIfhk+m2Iz5vrHOfvCdl7TpKK83rwA7XMtuAyXMIkVoJD3tX+vxJ0dIUk
	BOeZwyFn1avbSiSTzGURNYMhaFJ6LcufeS1kDHri1+Qriw00QDZgWun9jepbqki8TzA7Cb1XxO/
	PR/mvx7nWvhkylB1wNqJMN37L4ooO1d7Ld36SmY70tyFHxwpzl1BXns1tDC270pOzO1TUp0Jc9i
	qMtrQF5qC1cNkq2At4OKtkI9Mj0x8us5KGLIoVCZShFDIvzO5xl9AghISwv5ESzBDhZR8gThgrs
	OUWI3bRWqQAJEclx2SDanNfq59stz3vedRrLW5W/NLXBN1t93IFGIPfW3OkEax+QBP5OITTGeED
	B0q2g9jYQD1ZUMcHrAVWiodXMIVi8Bug0NrDp1HOHOMSQHYR8jWAr4EvDqbFOw9TVnoCduBG5/o
	sUAFFf/olBa5NjiCk/BThr775kg+De/Aa/IpTBaK7YP+rJbmbNhIVM99A48UN81pDt5VAHLMyb5
	paenTWnphRflrEpxvF9/Q+qfzMdcInr/JCASxkOjt/uLki8eWjsBlKQF
X-Received: by 2002:a05:6000:430e:b0:4e4:eff0:3df2 with SMTP id ffacd0b85a97d-4effb74d577mr36238318f8f.0.1798548550827;
        Tue, 29 Dec 2026 04:49:10 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:21cd:def0:a01d:d2aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm65887774f8f.44.2026.12.29.04.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:49:10 -0800 (PST)
From: luca.boccassi@gmail.com
To: linux-kernel@vger.kernel.org
Cc: keyrings@vger.kernel.org,
	brauner@kernel.org,
	dm-devel@lists.linux.dev,
	Luca Boccassi <luca.boccassi@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] dm-verity: keep restricted keyrings across module reloads
Date: Tue, 29 Dec 2026 12:47:57 +0000
Message-ID: <20261229124831.1309521-1-luca.boccassi@gmail.com>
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
v2: split selftests changes into separate commit as requested

 .../admin-guide/kernel-parameters.txt         | 10 +--
 drivers/md/dm-verity-verify-sig.c             | 24 +-----
 include/linux/key.h                           |  3 +-
 security/keys/internal.h                      |  1 +
 security/keys/key.c                           | 16 ++--
 security/keys/keyring.c                       |  7 +-
 security/keys/process_keys.c                  | 75 +++++++++++++++----
 7 files changed, 89 insertions(+), 47 deletions(-)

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
-- 
2.98.0

