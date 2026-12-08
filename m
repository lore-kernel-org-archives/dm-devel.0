Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740740;
	b=xkZvH0DSdZHOld52rW7ComZR27JuhpVBaRxatlrkeMFJPA8yq763EnPLOvudzDerV1qW
	 Npx2iCqBuiOXNx2eUyWQy07lVEFEZx8wm/x9RpW48riJ6HtJZs7LOniDqmqp6SVgZXMAK
	 DmgFZGNAE+DWnpnpmDLcBdW2iFoJEQiEi4oF9w11tzfK4LPF+R66zbJWMDrIXUJvCqqLd
	 A66vLtVNkphjXTg0Dd+a81ECp6qCghdN27vMVhUD5ct/vdytkt4UpsEcwwJYVH5Vq4ZW8
	 UUu6AYC1XJLtZaBNAk96n74qVF0skUAgiswycTFdYTFCZ7EGb4u9u5czUdiPk5Kp3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
	b=AHi96Iq0JAcRbqvpiO8/SkSNxebPSHasvxIYNEJDxAWCiwV3G4wOkYENKAaRuE9GRHh7
	 0hwirkNXIwgt7PUfz7bG35KfK2MPYsT2kBbkO2BzmSobzWL67OJOWxpK/zdcJ1n0TmsAJ
	 WzzeboASbcjI2cOTcAy+6uHh4cuDbRbrxpJSyvRipcwA/2Dh8e9Z4NAtHquG4/J6TH8+H
	 o0PsrRmvsYDB1/qZ/yBU+eXnQgBwY/PzLmldaNxlRUEJuXv6kgz6HoFuZN0tF8Nv84jSl
	 cChc/cGD7BFeBOdzsr0quzRWTBirhe7U3cIMqBM0zcdRvILzbFRmkoAnzY1H4kfgc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CU8ivvQb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814AE606A335
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 14:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CU8ivvQb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so3034848f8f.2
        for <dm-devel@lists.linux.dev>; Tue, 08 Dec 2026 06:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796740739; x=1797345539; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=CU8ivvQb7ct/RSSvl7Sr+itmnU82gfl7yMJmyAz+GlKuSQoLTPo9MREdZGQM1JcmTs
         A55VQZAh7oobIUH8tTAXn5igurJgJF9fzxJppvMOW+Q9dD7S8zxpEAX6F+fx5HpYLXvc
         LQT7/50guWSxeFUgJ+PXOMM/O5o8W0m23S743vLrJ66Gs1vrE0xlx8r8sHM3QgP+yK53
         yUyQohUhfGOVE3SpafoMSBzNYNx8A6njjHLc36Mudf6pczJVyy9yI+EYs89LXHj7NqZM
         QWo27FAVkjwujQtnN1vLMvnc6F6BlqM5TkGiKSrrhdHyTF/OpTP2c7ci6hZgrui/WGo1
         EOVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740739; x=1797345539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=t3e3IXD65qesa1KJL4O/xa3KQ/MIeBK0bwAFBwC3Ip2R5E3pLjnnjBebvpDNNbBrkr
         REk9vSByoq4/nz1JyjKigWirE6YAkDnlX1tbyYu9A6tRjPIaGtLNeUUx797hRgFes8x9
         cDrfxTOTP0zx8NHuzqpHI8g82Oji9MicETbzUifOyAK+6vzWWPMg88lQlNWXE80iyrbf
         jI9OS7VYC/79MQEJLaOubbMMhzEZDwFK/cmEGMTfsx0l7GMKlbdDDbZXFmXD8u8udTMv
         T9Fo7lAgNI4RM9enOho+8U0hwqli1zt9MZo23/T9BuOpH8+1CUknYnHfppU2pPRFHIfv
         wHFA==
X-Gm-Message-State: AB4q+uGbR7d96tN5mwLW3GdfbCXRarqfbWi0vZ/79GDPHwG3kDCb+NdB
	WZaD8UQcDi9htzXEzvzIXSgaKzmh83q/ZjB6/xx4UvZkabAwTJQa1ULfQFzEMH9+Eek=
X-Gm-Gg: AZFdTZeeW0tuHHqX3LcWc/a1nHJwcNs3Mjx/rqUsGKhPlp4jWfK2MfE6Ow0epDyLMYZ
	YSx/pTHkWjQ88gOEZm31YoPSEhVLOJsdrpIl6EzQVhKBma/hzvBt4D4pnAPHymW+etsvcxygI+V
	iZ4+tfhI/GAKvflL34VwwFxOWd2/I1MRS0C2kLBOi+FWqTdOYHT1jzBiFD7+MH+05IPL8oLShOX
	DCQpnx3YI3cwyv0WwGuVf56eShr4loZUt80/IqNh5niVlpCNLpfxsY4k60LhXvFoPy0uFeenv+l
	0VObanQEiPA4JO/fe9kJFR4hhqbWQLuZrAe0HaKIuD/rD1HVK6Pc4GQ2R+bFEvDhsQ6Wz/rruiA
	O0csTvjSBo8Cg+/3EsJbeu6ecdydafgn0NRJ1XZwLFfpQr4H4t4P8MHhv3NyoyS0+lsDmAFkFja
	dU7I1opySihgsB7AeisC7D84eWk6zCGF4d1zk9sBVpwWL2kw8TVz++r2sN+s4wdhvrXODoSdYQW
	51ZcTsTe4+nYUwsDYxG1virFOK9uoTb2Drip/jFgilu5SquXvjXDHfQOZ2Sgya+Hls8kxcqwS3H
	bdu2puaApnJ5BjAxcvgZQaA4o66RezFH45cgYYJ7XqJO0V/VZu5goULBoQE882vrTW60wGAT2w5
	ribh1/biPpLYltRat2DOFpbY8xHsHIje2sC0gv2sG
X-Received: by 2002:a05:6000:310b:b0:4a9:b2f1:aac4 with SMTP id ffacd0b85a97d-4d1e8611ebamr31965284f8f.22.1796740738746;
        Tue, 08 Dec 2026 06:38:58 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1738cfb80sm32910795f8f.36.2026.12.08.06.38.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:38:58 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v3 1/3] libmultipath: constify functions in wwid.c
Date: Tue,  8 Dec 2026 15:13:04 +0100
Message-ID: <20261208141307.224909-2-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208141307.224909-1-mwilck@suse.com>
References: <20261208141307.224909-1-mwilck@suse.com>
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

