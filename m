Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479735;
	b=LtY53JqWLXuru0+V0yQDyW+WHScWzEU1KStKl+5ZbZ9fu2gribzdohidYVKfD0YMVel3
	 Byq4Yjti8+W1sWl6qANnId7k/Q6+k4PNPdWTv9Tkcimhgs3aTgpeP7uDjD89mAm4KMKjy
	 kDJv9/pz6oj4tvnHfTFx0J73UPuTyJtbgQ4aVo/leJjdonJ4jE/kOszwWvGp+yEdX646u
	 Adac7X0hgCCXPFfjaIxwMxrJqfZL6UJE711z5l7kTeVztTSi8rdNZWnsyEKr2Fak18sjn
	 cEnhm5Zk14Hc0OuA6Sr/aaAKTV6OMpf+cUiJ7eN0CkiBrshZ3L2erLcuUN+bs3jwblA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479735;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=02Ui+RgL0czVumbg/8alzZMeW2RcP5KBmw7fm+hYp8U=;
	b=v7ec0IFsrfFY+f/Mjggvhbvai/XWPP7cJERYt4YhFPFocKJTNiMt7vkzIMXy+ZZC/JpU
	 8vY3kyLfhqL6VpKSmJvNMh1Z/tDh/92rH8wEtjPvDeLkNVExHPgIKXpd1ZFJlTwSMK6MU
	 ikFrFYnzbSH3hx/VQh1ZnjjFOqbwCS1JcLluPmx/7KnZ5yJwfvrT1gAuezKYAuAybTPeT
	 a4zZ1nFJNpY1GpyXwbhx6j53icET242Vr4eNMnoNn1AHhZscHhtLdbE8G4p/GmRdGmCTw
	 54aRKlIHdzm+W78vkrTbY5Wys3LmRVAPo0UJkwB3fdBrizYffEoiaxPFQoyVkzZCElQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNKZUPwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF434606A31D;
	Thu, 17 Dec 2026 03:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNKZUPwu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797479735;
	b=FDhLdJigParF84H4Y+KkmCfvHTOr9U3xaBNRoAB+5cWLDSIH2XwbiwGxen+5XJDQHU9z
	 4kxIUKVrXaZdKJgllRZgiP84JD7j5EQll9YEdXsh48sfWU+nA12S0hY/UKIPU/PMVnwij
	 I0G7lLt52g44O3wKncIg3cjtfo7bLBQvbUjhSw5Qm8+4om3XXoWAnsjSwScVxlJvXWXVs
	 zpPKIihhHw90XvFnXMErUeaUDd+KoUdmzB+yWfyGYjeL2A24Wkkm+VCm3PfWmCgNYod4T
	 80NRRWNaeNvmQOWPypgW/RaS4EZro/XFWk3ivyeNyh89PwabDM6jNQ7/SgdnP+KeZrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797479735;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=02Ui+RgL0czVumbg/8alzZMeW2RcP5KBmw7fm+hYp8U=;
	b=rQgp0BfQIDC9O2Yknp7GztXmXWX+2ZnKlOzrUwVuDYHEzTw+iDi97vNQpWx+FR6r4joO
	 F2dp/X4EcCuYv8UmVdPSh+kxdWVHfSjHwM9dJqQfX5oUaDh9Sk51KddoxfPzT4Cas0bQ9
	 pKe0MLQWyuOhvjTy9W3vbMqhrSMTfbCl7YdGdcglP4OtVknE870SIa09X/zE6qZigON3K
	 YFwP6wmk5+WI6vxv9hFmCHDDMyVNf82vXdw12ADTYKwMPUuxhMCwX7eWauo2DaMpmBFxx
	 rfejiCP+Jg165xRgCBYdst7XF3hMjgzA5HK0lp6LOpFy53AiM9QRNZ5GZs/4RPE5FjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB4C71F01564;
	Thu, 17 Dec 2026 03:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479735;
	bh=02Ui+RgL0czVumbg/8alzZMeW2RcP5KBmw7fm+hYp8U=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=mNKZUPwuJM5QyrcniG/LWHIUNgHrjpnPXQzoV6jDIRaOcEeJOSRtO5tiXAKp1VkVz
	 qc5HI8cpbSMLlOyg+frhak/pu9vyopCG0Fhetlvq3AAKkT+HP9ySSXLpJt2NiNS/13
	 /bZZLddvhsg2YuVHesKS59pgvFaWNn+cQWYTxvmxcJfz6DmXOktaOt26ICnwcpDtsS
	 YpnaXVSWzqhK9NJ6zuWA7PseFkqlipWI+qqGLJ3F4LXgWPA0FHlGPQKFWI7fEUcITN
	 SKNoOYZZeshnjWqsNJ9lLJCwDoD5yr/0zCi40WedquYkYYkM5x1uzOREBdn8DQ6dpc
	 R98phHuPPu9mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C43654A0C;
	Thu, 17 Dec 2026 03:55:34 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] dm-crypt: serialize key manipulation, table status, and
 suspend/resume
Date: Thu, 17 Dec 2026 11:55:32 +0800
Message-ID: <20261217035532.382-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797479732; l=5665;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Sd5s9AEFRC1x9r0uKjmDHnEw4cAdhF7HCL5WuFt5quk=;
 b=ShN/8ERAvfqr/Dh1L9Bt2liJiVGCBLmyv9WRgjMdMdH8TXbOwPcbQSYqvBPbkwBhC5VxpUaQT
 TAuF4WuVv5qA1pK+bhc5M4VYsvRjSr2IUIlrLmPxa95Pqp68LlpJb16
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Device-mapper delivers DM_TARGET_MSG (target_message()) and
DM_TABLE_STATUS (table_status()) under the live table's SRCU read lock
without mutual exclusion.  In dm-crypt, crypt_message() invokes
crypt_set_key() and crypt_wipe_key() without synchronization, which
free and replace cc->key_string via kfree_sensitive(), overwrite cc->key
and cipher tfm keys, and toggle DM_CRYPT_KEY_VALID.  Meanwhile,
crypt_status(STATUSTYPE_TABLE) reads cc->key_string and cc->key locklessly,
and crypt_postsuspend()/crypt_preresume()/crypt_resume() inspect or toggle
DM_CRYPT_SUSPENDED and DM_CRYPT_KEY_VALID without serialization.

Concurrent DM_TARGET_MSG ("key set" / "key wipe") and DM_TABLE_STATUS
ioctls on a suspended dm-crypt target therefore race on cc->key_string
and cc->key, triggering a slab-use-after-free / double-free:

  BUG: KASAN: slab-use-after-free in kfree_sensitive+0xe/0x50
  Read of size 1 at addr ffff88800d936380 by task dmcrypt_key_rac/100
  Call Trace:
   ksize+0x1c/0x130
   kfree_sensitive+0xe/0x50
   crypt_message+0x1e0/0x520
   target_message+0x4fc/0x6a0
   ctl_ioctl+0x362/0xa10
  Allocated by task 98:
   kstrdup+0x35/0x90
   crypt_set_key+0x2ba/0x640
   crypt_message+0x30e/0x520
  Freed by task 99:
   kfree+0x303/0x530
   crypt_message+0x1e0/0x520

Add a per-target mutex (cc->key_lock), initialized before the first error
path in crypt_ctr() and destroyed in crypt_dtr(), to serialize key
manipulation in crypt_message(), key/key_string formatting in
crypt_status(STATUSTYPE_TABLE), and state transitions in
crypt_postsuspend(), crypt_preresume(), and crypt_resume().

Fixes: c538f6ec9f56 ("dm crypt: add ability to use keys from the kernel key retention service")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/md/dm-crypt.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 02038a9..237c9e3 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -232,6 +232,7 @@ struct crypt_config {
 
 	struct bio_set bs;
 	struct mutex bio_alloc_lock;
+	struct mutex key_lock; /* serializes key ops, status, suspend/resume */
 
 	u8 *authenc_key; /* space for keys in authenc() format (if used) */
 	u8 key[] __counted_by(key_size);
@@ -2755,6 +2756,7 @@ static void crypt_dtr(struct dm_target *ti)
 	kfree_sensitive(cc->authenc_key);
 
 	mutex_destroy(&cc->bio_alloc_lock);
+	mutex_destroy(&cc->key_lock);
 
 	/* Must zero key material before freeing */
 	kfree_sensitive(cc);
@@ -3241,6 +3243,8 @@ static int crypt_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 		return ret;
 	}
 
+	mutex_init(&cc->key_lock);
+
 	cc->key_size = key_size;
 	cc->sector_size = (1 << SECTOR_SHIFT);
 	cc->sector_shift = 0;
@@ -3548,6 +3552,7 @@ static void crypt_status(struct dm_target *ti, status_type_t type,
 	case STATUSTYPE_TABLE:
 		DMEMIT("%s ", cc->cipher_string);
 
+		mutex_lock(&cc->key_lock);
 		if (cc->key_size > 0) {
 			if (cc->key_string)
 				DMEMIT(":%u:%s", cc->key_size, cc->key_string);
@@ -3559,6 +3564,7 @@ static void crypt_status(struct dm_target *ti, status_type_t type,
 			}
 		} else
 			DMEMIT("-");
+		mutex_unlock(&cc->key_lock);
 
 		DMEMIT(" %llu %s %llu", (unsigned long long)cc->iv_offset,
 				cc->dev->name, (unsigned long long)cc->start);
@@ -3633,26 +3639,33 @@ static void crypt_postsuspend(struct dm_target *ti)
 {
 	struct crypt_config *cc = ti->private;
 
+	mutex_lock(&cc->key_lock);
 	set_bit(DM_CRYPT_SUSPENDED, &cc->flags);
+	mutex_unlock(&cc->key_lock);
 }
 
 static int crypt_preresume(struct dm_target *ti)
 {
 	struct crypt_config *cc = ti->private;
+	int ret = 0;
 
+	mutex_lock(&cc->key_lock);
 	if (!test_bit(DM_CRYPT_KEY_VALID, &cc->flags)) {
 		DMERR("aborting resume - crypt key is not set.");
-		return -EAGAIN;
+		ret = -EAGAIN;
 	}
+	mutex_unlock(&cc->key_lock);
 
-	return 0;
+	return ret;
 }
 
 static void crypt_resume(struct dm_target *ti)
 {
 	struct crypt_config *cc = ti->private;
 
+	mutex_lock(&cc->key_lock);
 	clear_bit(DM_CRYPT_SUSPENDED, &cc->flags);
+	mutex_unlock(&cc->key_lock);
 }
 
 /* Message interface
@@ -3669,7 +3682,9 @@ static int crypt_message(struct dm_target *ti, unsigned int argc, char **argv,
 		goto error;
 
 	if (!strcasecmp(argv[0], "key")) {
+		mutex_lock(&cc->key_lock);
 		if (!test_bit(DM_CRYPT_SUSPENDED, &cc->flags)) {
+			mutex_unlock(&cc->key_lock);
 			DMWARN("not suspended during key manipulation.");
 			return -EINVAL;
 		}
@@ -3677,22 +3692,30 @@ static int crypt_message(struct dm_target *ti, unsigned int argc, char **argv,
 			/* The key size may not be changed. */
 			key_size = get_key_size(&argv[2]);
 			if (key_size < 0 || cc->key_size != key_size) {
+				mutex_unlock(&cc->key_lock);
 				memzero_explicit(argv[2], strlen(argv[2]));
 				return -EINVAL;
 			}
 
 			ret = crypt_set_key(cc, argv[2]);
-			if (ret)
+			if (ret) {
+				mutex_unlock(&cc->key_lock);
 				return ret;
+			}
 			if (cc->iv_gen_ops && cc->iv_gen_ops->init)
 				ret = cc->iv_gen_ops->init(cc);
 			/* wipe the kernel key payload copy */
 			if (cc->key_string)
 				memzero_explicit(cc->key, cc->key_size);
+			mutex_unlock(&cc->key_lock);
+			return ret;
+		}
+		if (argc == 2 && !strcasecmp(argv[1], "wipe")) {
+			ret = crypt_wipe_key(cc);
+			mutex_unlock(&cc->key_lock);
 			return ret;
 		}
-		if (argc == 2 && !strcasecmp(argv[1], "wipe"))
-			return crypt_wipe_key(cc);
+		mutex_unlock(&cc->key_lock);
 	}
 
 error:
-- 
2.43.0



