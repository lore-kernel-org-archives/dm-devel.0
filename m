Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203961;
	b=XFKF+n6WlTNHrhQf+qIPrpNYY5GpIve5PUcXiNIousETzhgr4C1ePahPzUBAiTDAMbtH
	 GLkQDWeZlzVNRQipDNVLIpSLc07PkG/DRkPDJO1ADbLq6tXOW8lUUGPKfyiOOZ2u33rCa
	 cN70WzVwTA9ZsioycstrzeT33WqsdRPoKL3WG0ElMP3aBwVFhtPVVjICm2+fe9WmSm/2w
	 UtZ/M3O9gWb8vehun4kTV+7FY/R77e3IREb+RCzKPuOhJKkjrbIfCQaVPQ8yZ+tzDIHK3
	 A3pOJzv6zwO2q9zlj4A+51kxYfyXmVHbQtdenHHKX+0fu082r19IAJIaVKL7AEPZAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GBccpgLUtgVvcXj21mkqVNPN9k06ZPeSz8jg27KknFI=;
	b=xcW3RJCDEQIavWIE+uPpX1xRhGUVNRHiN2mH8NB0MFNaddCQ4iXA+4yzIvx+hNcuERSA
	 Wk8HXq7plWu283pOqu8wtfc3qECmzLHG9CPMbPXdL6y84XbGOvblF+J7IpHtXU18WmGae
	 4pM4R45OoFmYBR7iyjNup6or0UfgYBYYEU0OfQs5F9F+2KLatEidyqn6V5kBrvb1C9jBR
	 Fy4jQs6jWSonC7B1ryn7fNz8iDYbKk++Oh8AQbTn1KctzvmxpWGqv575NOZTbIIs06L3j
	 TeSilygBhcKYrwz89GsQwmF8061YxHw8p11pENdwvNtBoiu/VBakxc0F0myVlv8NZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=D3161xGe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69473606A31A
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=D3161xGe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-384d74c9dfdso2204227eec.1
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796203960; x=1796808760; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBccpgLUtgVvcXj21mkqVNPN9k06ZPeSz8jg27KknFI=;
        b=D3161xGeI2X9852wgKG4qXtn20funznJ+TaNJ0mp2dHHy1wCWBOH0iQ7AfGIG4I2Qw
         VxwkdvEMCjrztHKD8DHIqogk0JIbmRoqmfb9evurSfpini8p1km7mqyf/oEaGcfymtRN
         R7TPBY1BigDfuPTSw1O0QaGgmsyVmujLPXY4TrI+rR1CFWN+7dlaoscR6UxfEOBU/FIu
         C73jx/mnzwpA/YPaTYuChD0VIZ686qM3kvQBYRy7KUhy4ePJfT79Dw0e15PiFVAIUAFf
         KyFml5VkcttLTkS34qdqJVBVxUix/Sr39X6L5Viedy2SGG/xWvr6Hi2YY3rhaPh+LP5t
         5hcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203960; x=1796808760;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GBccpgLUtgVvcXj21mkqVNPN9k06ZPeSz8jg27KknFI=;
        b=iEgBdT3/a6+1hFFDYehXeEh4gSmy4oucYrftoGs29MYzyym9ils05bqmbuKz01ISGo
         WOgT5/IHw9YMSMwUHIJzWu/dSGhZlXV/+mvtk1oQuq+6VexgwKwKIpE1ef4cddoCgbBI
         6Y9IGtuCSBr3Pd4wJRwchQkLANbt0HSKkbwqkS/F4FwKyXyKXlykUuX8mnrkUlT12qKb
         nzyzIfrcgMXsSFWCWQHMktlXhRGR9ZhlY1loIjoW7kuEkYdPB6L3B9r4d87luQAtrFfV
         dnRYqxGAK2kI8jHgS7/EPB7ZMnrESDffmxi/r+KAWsfE0ITvu+ZNlEFaPQ3UUNvpWC3m
         FEUw==
X-Gm-Message-State: APuU4Z8er3oopZY8017lEh81qvR7i8D0wDV17CMrZaK0B03OaMXGcSHc
	A8Hq2wHRo+MrUUskzPBz28bL92HHCgguoa1SyQQ37urxo5uJJUzX4sSEkEi826orCw==
X-Gm-Gg: AZFdTZefM7YPAUTyGpnn/AWanA26Gii4TAl+TWvH36rgQ/QrkQDKksuplWEAQrCw5yQ
	O2rzfZUJR/NAVPA8yPxASdGPjnGD5SP22c/IS7ke7Pfe9cqCAmlbCZC2s/bWSyp40XqlcWDwrL2
	xCT73QZ28JzudBDRzhl3RCbQL5IblHUqUsm/Ut3QD/+j5pZk7mNuYJD8vVSVYuRCE08VQNdM/NO
	CAx8KSoHep18C8zbgnciVsOzxi2VoCw2/BW62meb5gqlmGXM6lQ8/7SdvUQuy9H62ozSer2T+2v
	R0WgoS5eWZ2Ew85d71aexu8NHkMLu+XjJgobtI8xrlpeoB+IJvA+gcV/Pv3zEs/zPY1Qwm5BZvH
	I+cs1gFtCzwJHKwYplwshV7V5PVREVbXPdXXWE5QCzfCd7o2FWwvBHdc9iQgfhoLYn1JlW9Tnpi
	kSY+f/BkAcxwbtTJFijO8DpheT48n95VqA67pLh5aXRM0Wz0Ec7kcw7Jw0eTh/ilYXl1M4QSRTU
	6ti16Qq2f7HQ7Auz9MoMpBzVtU4+7mIEVPDPjY5tADolDkmv+fUauzFyU9iswTwjujwqIgVLxfz
	qxQHL+PMplUe8IQoba9CkZ06ud5j+g==
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr55525376c88.1.1796203960373;
        Wed, 02 Dec 2026 01:32:40 -0800 (PST)
Received: from 03-dm-crypt-key-string.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm91784173c88.12.2026.12.02.01.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:32:39 -0800 (PST)
Message-ID: <6b0fe5b7.5bfb57e8.1d4746.834e@mx.google.com>
Date: Wed, 02 Dec 2026 01:32:39 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
Subject: [PATCH] dm-crypt: serialize key updates and status reads
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hello,

Please review this fix for two key-description lifetime bugs we observed
in dm-crypt on v7.4-rc5.

-- >8 --

A live table reference keeps the dm-crypt target alive, but it does not
protect the lifetime of cc->key_string. Key updates can free the same
description twice, and crypt_status() can read a freed description.

On v7.4-rc5 (fe6ff8d5d675), KASAN reported a double free in
crypt_set_key(). In a separate 120-second run, 472 table status lines
returned an incorrect key field.

Add a per-target mutex covering key updates and the key portion of
table status. On an rc5 build with the candidate fixes applied together,
we saw no KASAN reports or incorrect status lines in 120 seconds per
test.

Fixes: c538f6ec9f56 ("dm crypt: add ability to use keys from the kernel key retention service")
Cc: stable@vger.kernel.org
Signed-off-by: Rahul Priolkar <rahul.priolkar@asu.edu>
---
 drivers/md/dm-crypt.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 02038a9cd..de44a550c 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -232,6 +232,8 @@ struct crypt_config {
 
 	struct bio_set bs;
 	struct mutex bio_alloc_lock;
+	/* serializes key messages (set/wipe) and the key part of the table status */
+	struct mutex key_lock;
 
 	u8 *authenc_key; /* space for keys in authenc() format (if used) */
 	u8 key[] __counted_by(key_size);
@@ -2755,6 +2757,7 @@ static void crypt_dtr(struct dm_target *ti)
 	kfree_sensitive(cc->authenc_key);
 
 	mutex_destroy(&cc->bio_alloc_lock);
+	mutex_destroy(&cc->key_lock);
 
 	/* Must zero key material before freeing */
 	kfree_sensitive(cc);
@@ -3317,6 +3320,7 @@ static int crypt_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 	}
 
 	mutex_init(&cc->bio_alloc_lock);
+	mutex_init(&cc->key_lock);
 
 	ret = -EINVAL;
 	if ((sscanf(argv[2], "%llu%c", &tmpll, &dummy) != 1) ||
@@ -3549,6 +3553,8 @@ static void crypt_status(struct dm_target *ti, status_type_t type,
 		DMEMIT("%s ", cc->cipher_string);
 
 		if (cc->key_size > 0) {
+			/* a "key set/wipe" message may replace key_string and key */
+			mutex_lock(&cc->key_lock);
 			if (cc->key_string)
 				DMEMIT(":%u:%s", cc->key_size, cc->key_string);
 			else {
@@ -3557,6 +3563,7 @@ static void crypt_status(struct dm_target *ti, status_type_t type,
 					       hex2asc(cc->key[i] & 0xf));
 				}
 			}
+			mutex_unlock(&cc->key_lock);
 		} else
 			DMEMIT("-");
 
@@ -3669,6 +3676,8 @@ static int crypt_message(struct dm_target *ti, unsigned int argc, char **argv,
 		goto error;
 
 	if (!strcasecmp(argv[0], "key")) {
+		/* DM_TARGET_MSG calls are not serialized: two key messages free the same key_string */
+		guard(mutex)(&cc->key_lock);
 		if (!test_bit(DM_CRYPT_SUSPENDED, &cc->flags)) {
 			DMWARN("not suspended during key manipulation.");
 			return -EINVAL;
-- 
2.56.0

