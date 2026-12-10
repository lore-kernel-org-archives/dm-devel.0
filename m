Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943152;
	b=2K5VY43+gzRssOhU8qFuETG+acxZ58JEwwDQsobWVBi6MpW+2tFDVR5Hpnjj8PGc7hjI
	 bBkxZxsgCSu6D0KiiPyfUR77uUJEHQGrE+s5kN6UTxR8yYv1u8urCPZcP8EKK5ZVN6chA
	 R2W8oY8HV8ClcC0qPu+xx1ZNjLai/7NJc5gN5EJMQUr2cwtiMFdwuGBorpi4s2v+7umRa
	 KdARLGmLChGMsn9ZlWRYjcUkRiUNCTi3946GEAyJOWGK6wEGSl+MEwRGpjZYeyUh4pzVZ
	 kbsXOIJvzbCC9ejNZmmlj9aWiWr/AWTJf2e+X7NgHpXcvxQ7ZFndz5MiQBxZ2XzL/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
	b=URntqFS4A4+4qKbSrWtTx+MqSHOhvDWdW/tlA4veCV9Jbb6mgWHgukbPDqNDHbB4kLBV
	 iJliaH/RRjFvHk86tKxzuMjN3jJyBDx3nPYHMJvKaFVxirl49UvJcxgfkom0cRKygWImb
	 wBVnzbFdXFmnAUrh7LJ6pmoDce0OQGvhRg8Ct0gh+kPls9fWpQKQKyEoHHD9k7oC0sgGN
	 9CKWNHqdQ5efg2Cvcxs8v5dUd12c9ygY0/xP8o0UcX8BRuAfvL4iaB2iHFrHOmCFRiIRG
	 WjxyKjhDpAawKsXG8TsuuV0Cs27poyLHzsQwuRMB81bZvjuPyXJXK18qbIWXarJmBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G0Yfr7NC;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8761606A329
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8761606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G0Yfr7NC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2849f8f.3
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943150; x=1797547950; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=G0Yfr7NCIsa2goC8gGBMP92hAXVFMdK+Y0NZm6AOM4AJ+Gxqn4b78me5gzJrBvbfDI
         +WteyOTIFfw2NKc0Q/hG1dew9s6C7gsRluDxoNhJgO3owdQeM4Nv23GC/+ydmRPrgrrC
         j0jmPwvhDOjsY1YT3nyxeqpHibLCqaYB7WR3hw8X314UOiRxOoMxVr+kv+faxdQ3+yig
         SvATa2WmWN9fCSsLA17zOdWhudB1pz5JUgs61aN5tBHwDQd2Oud7Ky8NBWeVs/V6ITYG
         aJJbOb4UKx5DVK4fghoY386CXCyPoUcVfGAESz8b8WXFx7g/pVA3GZQN+6pUWWO6gO/g
         hqng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943150; x=1797547950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=2mRG1E8gffRiJCqLozN2qKcW4MrATSRll2zChWn91zOSj4KoPgsf5n1BKwOUNmauSZ
         Fq8GePqfyCPQhbTjsN0cC+Ra9pgc4eA2JctercRE2DnK4ieq1aoEzY7am2LfDJFi+GEM
         ki5OYL2wbABkGbFsQ4F9XMO2cmU8audIqbUXt9fjgZchKOGZIBB5OE8SzU3SHGAxzFup
         aR5PN3dQqn8EFpuXiBPhdTGHq+CQjulx/aE2qcK1hJnO4f95tmvK9GwLUeqMXQyQUlLR
         LY3zaZd+G7TdAy+PoPet1oKxJyjQGk5HFbkVTw7dn1lN8a/I7YYEJqa4HSbzoC5ZD2M4
         BvYg==
X-Gm-Message-State: AB4q+uGBqDiVHQy1VMtvxK6YT3KecUUAbxsUvPIBd2GAT86mw+HYyWIc
	OQTSMBi986hk6EnhkhUT7iOVGu3ErbkKNqZRRvdSwWoh2Rm2aVxZFCWflLXjODX8R28=
X-Gm-Gg: AZFdTZcGbrpoZj3g4D2p0YuHjnMdaOy744LM9jlt/wn18MCuvECgoXjEihXO6VNL7RU
	syv+KBbA4pp+yaJunJtNrgKa4Tu9ZIMRaI6qXLkINeoEvAQt5iWUEVtEiGXk5G3e++9TufNS4IC
	3BRNzxUvPJ48mOUlM2+rjz07+PlxCftCgkOCUtkpMsiV4dTtqRS590lvoI90WYftm4hl9fHmzUw
	PGwom3yur+SxG/5eF0z++m2llkweYBWJPkeDocy9pMaEcq4PoDChdDt2+NLkI878F+pj4Y5T7fi
	wAMxuc7vqjKfa6xoOnk3n8yyq7Hy4SJ3UT8kOWinWzXSW+vK6P2Vk+/XvIzesfy3L07/YwMUhsB
	vbQHl/y9nyVu9Wn7g7bSnipiJ5De2RCjBztlzxKWeVbgs+zWb4g0gp058yGE21z5xL1GDl4ecCS
	r+F6dA+AUr5YbB+Teqeigqf/1lwIqwvBqH35ug3s2W/ToZuYZn7hHfKWw+YwhAzvwYDzG52BnCS
	v9UzD5QwqYgqGerwjAqGgeTdNqgDsD+4pbUvFnPLmNXIcGmmN/XVzQy5T9ZhlCbElAco7TitDwh
	S6INoB72ehpSzWIYmlPfYHyJgtzM2FZQIB8u49BZCMNqQ/sT0rAD/KodLds/jBnuDz4/nYCfwh2
	EVLyfhfV98dj7RAkx
X-Received: by 2002:a05:6000:1789:b0:4a5:1789:90fe with SMTP id ffacd0b85a97d-4e33d4507fbmr1130479f8f.32.1796943149956;
        Thu, 10 Dec 2026 14:52:29 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b3496sm1246399f8f.18.2026.12.10.14.52.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:52:29 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 1/5] libmultipath: constify functions in wwid.c
Date: Thu, 10 Dec 2026 23:52:02 +0100
Message-ID: <20261210225212.142006-2-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210225212.142006-1-mwilck@suse.com>
References: <20261210225212.142006-1-mwilck@suse.com>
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

