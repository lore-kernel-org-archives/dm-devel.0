Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943303;
	b=ZDH+4PwJ09lAJbQNPpRWc9R0+ALFzEJgs8F0Kl4Tib6NzissPXYILzuqIwQMFplLLadu
	 +aUe9gzdLZpvJQHk6cWwJI03AvJi13B48qCUJ48U8MXBlvsesZQJv5U2meLfvXs3kJvuA
	 JVT7FQPg2EwPRsyfS4p03Dsg1XBBYoZvQc6CyXqCE8FZ3PsAWt+l6nvzuVYQprt/MDwj3
	 o5yykyYagwKtTHhuWU+ViEK2r45NaziLVggBmvS09nutypaEpKMBglJlV1glX+z4vVuCE
	 Y1P1Bad1vCG616j3vFiB9x0tNPauGPsDbhsSjSFvxii8N5LD8GPz+AjrU85uC4EF4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
	b=FvS0lwQw3xXbFxw1rOYn4UUp2yVpqz+xyCewRRReoiIABpStLePx2Y7Fv6nmNMWWBks4
	 nwV7PshIdkM+QtxPFUOADrLN0gB/IdBb292UAUdSmb+pR+3TK6ujM0qR77QkB+X6sjcFZ
	 FDWWibTeTjePx/cuQ1u9+lrh8yZwFJ8hz5/5YbYHbA3gUhepBngYZVdQdxWjl98gQSuUb
	 4r57REwCHVHrZ2RROlcjoaUR2MUptsuxpgXeeMGtPn0+8iVizzzzYPbstW3LwUzGJGJaQ
	 siEEpdtfXhb/u11dKgeM5KrTrJSKXIf0okO3ycGMBXTuYnmjuvyZdpmxSMs6s+Od+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Xa3k+gJN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CC606A32E
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5CC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Xa3k+gJN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso1043635e9.1
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943301; x=1797548101; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=Xa3k+gJN2VdWCluMoFo1WVcvvBoyPp7M55Rvm5Q7a3aa8R3kCk0H0OndQeo5iS9U2Q
         8g1NlpJ7/AyPDcOV2E1llbXdkCtt3gWOkbjwp9JvcWoR7GMvjeuE1RBKj8VBqV5e1SEF
         TB8MXJ7ImtJdNVoSR/vhaod9pxUAISwOhjXZUQCiyqMxf1Nax/l6CzEkVW/dPWbMw3nn
         2HJbjBcASjuxbDi2+dZcjruQrfecvxVCO2oOe3dMXnmObGPERbr+/pavsgoVnbYz7miZ
         Klp4pR9JDPLndS/ixrTN3C46AvoIgvFE+rZF4hWUXQLRhBFarJuZQeWIn3OVZC/xxjf2
         eiag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943301; x=1797548101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=Mj1p32qj4+D/IH2Ah4wElD2g9qLCJSGlONq+f/YlYb79ex7JijDDUr8nh2k6wjFXBw
         qwoVVduxsqELub+6mWyNkfmRPFG46ZXv9+LS3oPJBFG6fiEPvP7cU4CeNLR4YgepsBH+
         aL+A/ZfFYGLUEGZQ8UJjVsBAmiwoeJVLEWDb0ZICf+sdu/bbCmXRE1L+r4BXckAmMMEE
         7VKHWYbhiGhyFgn7ZwIsRfSrUJZ2YBfMdHiaURj6Kqg2vwa9jH4CiVewrIHgQGelvdBf
         Cj32pOTOZK9UXiPe0iU+ZjyVPmQWV2o7DKOMwWy3GCgZE/qihI8N68pVb35qB/IyyRl1
         1UJA==
X-Gm-Message-State: APuU4Z+Foh2U1SLkSFgPPg1OGy0/pEuum5TfIapahapEIJFvMZOVd5f3
	NoBagHUdO38EftigsxlReBQIsegwBBdGw4VqWwEMCOj4Uu2SWnJXlmFhMnti3E/zmE9HjuJCfOQ
	9W0iNTGk=
X-Gm-Gg: AZFdTZdeRLfgJSKPmxK41FjfHWmhzM5HpM/2giKtIEinaA+p+l4exREIbV+SNLg9o5Q
	Vw4Q1tIjx4mVQ0JQzjbOzM63WY2z6wjhWJCZq2ycgR3Jk6DqRQXuo0e1obbRhW/AgSp5jt1V+Sz
	XCIDyuSGjtY4FZSOBOoBE5EdF4k5TECFWMJwt14KrUDAilrMnHP5hxovnGm+OHAfl766MQMpWRd
	NhNgvCuYk6MUuj/DIh351pKCBksxIMbbydY+I17Bo1rP0IivXlxtElUONjt4spKZvAtm/dv2LC8
	47RKhtX+LVoXzysNCuthpsRbM0FPiIOs7KnqCwExH7weq0HV1L7MDyKYAeeyXRk0QpbMNE9AMc/
	E1Yz/IiNvjFfduDm8GXgaQNq+15cAs94EpoxP8kAG0qgFMu0bLcAES9/qLvmeitbyGrm5Ha90wp
	/ifqRXv/Ow2SEpknMnKVWFPzVDA57qtdD67lVu6LxW6FbOssVUC4SjuK89VoAGHRqxrr30Xt0i6
	6hB2BwJALADEYC63bKpTaDmy8e1ZPZxfrC73pvYo1o96h0NKhdQJfd6yxVIAScZ0tg4WB66FSwY
	Um0JWPHiRAuCRPrRFr7auP1ZZdlt5xvY2PvGV+eF34xkhiwabU8IDOYNmAtegIyBuTFDdir2KgQ
	I1IfMMnAtEOE5a5oI
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr12341105e9.31.1796943301006;
        Thu, 10 Dec 2026 14:55:01 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm1497355e9.10.2026.12.10.14.55.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:55:00 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 1/5] libmultipath: constify functions in wwid.c
Date: Thu, 10 Dec 2026 23:54:51 +0100
Message-ID: <20261210225456.142668-2-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210225456.142668-1-mwilck@suse.com>
References: <20261210225456.142668-1-mwilck@suse.com>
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

Use `const char *wwid` where possible.

Signed-off-by: Martin Wilck <mwilck@suse.com>
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 libmultipath/wwids.c | 19 ++++++++-----------
 libmultipath/wwids.h |  6 +++---
 2 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/libmultipath/wwids.c b/libmultipath/wwids.c
index aac18c0..42da2b7 100644
--- a/libmultipath/wwids.c
+++ b/libmultipath/wwids.c
@@ -24,8 +24,8 @@
  * Copyright (c) 2010 Benjamin Marzinski, Redhat
  */
 
-static int
-lookup_wwid(FILE *f, char *wwid) {
+static int lookup_wwid(FILE *f, const char *wwid)
+{
 	int c;
 	char buf[LINE_MAX];
 	int count;
@@ -57,8 +57,8 @@ next:
 	return 0;
 }
 
-static int
-write_out_wwid(int fd, char *wwid) {
+static int write_out_wwid(int fd, const char *wwid)
+{
 	int ret;
 	off_t offset;
 	char buf[WWID_SIZE + 3];
@@ -189,9 +189,8 @@ do_remove_wwid(int fd, char *str) {
 	}
 }
 
-
-int
-remove_wwid(char *wwid) {
+int remove_wwid(const char *wwid)
+{
 	int fd = -1;
 	int len, can_write;
 	char *str;
@@ -231,8 +230,7 @@ out:
 	return ret;
 }
 
-int
-check_wwids_file(char *wwid, int write_wwid)
+int check_wwids_file(const char *wwid, int write_wwid)
 {
 	int fd, can_write, found, ret;
 	FILE *f;
@@ -321,8 +319,7 @@ should_multipath(struct path *pp1, vector pathvec, vector mpvec)
 	return 1;
 }
 
-int
-remember_wwid(char *wwid)
+int remember_wwid(const char *wwid)
 {
 	int ret = check_wwids_file(wwid, 1);
 	if (ret < 0){
diff --git a/libmultipath/wwids.h b/libmultipath/wwids.h
index ee47ad9..5606ac6 100644
--- a/libmultipath/wwids.h
+++ b/libmultipath/wwids.h
@@ -13,9 +13,9 @@
 "# Valid WWIDs:\n"
 
 int should_multipath(struct path *pp, vector pathvec, vector mpvec);
-int remember_wwid(char *wwid);
-int check_wwids_file(char *wwid, int write_wwid);
-int remove_wwid(char *wwid);
+int remember_wwid(const char *wwid);
+int check_wwids_file(const char *wwid, int write_wwid);
+int remove_wwid(const char *wwid);
 int replace_wwids(vector mp);
 
 enum {
-- 
2.56.1

