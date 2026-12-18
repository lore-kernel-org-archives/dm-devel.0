Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636996;
	b=ETpxtsQX7DCJpCR1k/KNZChifiPPxzSVrDB6iirUBgtM5RYtFKS0+9pnfBJEQE3MSBwQ
	 0XD+SlZBAW4yyb71sbMjMPfH1EyzsV/fYPmqqU+eAd3lbmV1OrrCKFarULu7dDpQK00fS
	 BBRe6WTk3/+Zar3D40nQ8QaPeCoaT4kFzq60kGeIJawF/qGbHwrTpZnxc5oTsX8c2COUv
	 d6XngIGLrogLo3iTZJ20hk3YSjfs/TRapM9iBL+5aQvkRr13KQNLs00OTsx+Xqg3m+Yh9
	 RNrna4vTm3RsaaE1KVzPEr8MiAnW9IYLFg+S4on+SLQS1YSNrAg9vGPNcDSX9siMC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
	b=BWQRyVAEb2MMZm5gdhJKIse9V5hu9dscHIC+c0MtgiN2rrpkxzPP3zmsFvtBNM1rLqaJ
	 a3JfHAhubigI1c8aKpiMzZDgKnDehHjA/I9kKIuT+3C7I+p2TpipeP3MtCpRDxwHTtcVQ
	 UqkxVT1zEA+f/4nngHkFzT0xme6s/UkMpmwddjXaIagoNCkcCGAziKDS6ZeRcp/EBuaRO
	 c7U03hiD5YkThIqP30MJQcNmZaEZB7AH1E35TVsLFSNmZHChHaH2SApY3PCj7qZbS1KhA
	 p22lV2d7o/bAVgYaSW0ccC1FpRd1Y4QkcnA7ttmo+f7O2LsGOnTJF9EQjzWTDL1adiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dSDGV6cU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB33606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dSDGV6cU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so21203225e9.3
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797636994; x=1798241794; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=dSDGV6cUQDekTqUTFPIpfGsy3uZWHYPMwp+m6xScjI7Auk7LhSf6o4w0la6IoKAjGP
         K+OzMltbsbe9LfVRq9KG9cu+Zxyncz2cYvt6R6bw7W7jCBOxF49QTI0kxlaS/8IX/d+e
         EN4XRG7e/ZOqrIvY6vcRCZWE5pZwzBs4iEN2IHAXoI/7np2GQLTNqn0mdH96N/pRN1oA
         /Sj3nd83O0ojfbFwSMhOVVdItcohexJPbUPLadaDpgGRmjB6yBjGJTwSeVUMVP/xGbnn
         hvrJI935xPxi/czgkhedaBLld9a2FlzAT5uJ4i+hJngaiW5QfPSloF8V3NbkVnzfogm6
         XHqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636994; x=1798241794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZFES3KrWZVWaU7R+oS5I6N/tdMWLzNzV1f2Rdfjspc=;
        b=Wty4HV6hoiLsImmRrbS2TI2ebzbZyMXlFvHGJmU+Z2acKskeAaKWCE+V6Rxjq7Cq8J
         e3WPRpTemElVFZ9dyR/RLa+8/k4j694K3KkgCdh/ZRqB1iPkobNfcUuyUGl1QzKxDB+q
         GQm/+o1IMtoofsvMljyIGtyZzqOI52PgOHXPhEHUpTX54daiGTwj7Yc9TUKGy2VZFNiy
         bjxywwd4+ecjwVCxYJTa8y6aTkw+J+cQ7HJwhrGvFrPdVrf2AK9RGIRj823+320S/1QN
         MVpEaT57+qp7tePmKn65ZO1pGA+yNM96RRzrXEx8xsf6DRsQO1qb5Do/O3tQDlQ3sV90
         Ewow==
X-Forwarded-Encrypted: i=1; AL+hErG7PtDZlyHgdM5xz1AP/mk65xWgAGJzSE7kdlxoV8ctAF+SoJizl+qWAC8BO8XCXBWcwgHaCosvuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnp3EV/HW5aNS3SkebMtVolCTZF3Fvb+MHaIcsWfaMQ8vL/h+j
	cckkqoAdRSU59PpBqNQx9Ojj+EDdRjqRjqmOeH2MXk1xQeubGhMTzr0dkV6s0ELWw6c=
X-Gm-Gg: AZFdTZcoC5o4kH5r5BcNv/5jJ1yDZCd+srVtf7TTXgrUCRvqCDMSQoLMssQcHvqOtte
	Y13onIQNtL9LvMPeuhOLArGpur1Udt8LKsOO5HFGnhJEe+9y7IAp2eyqeEZJh+xwPaZUne9tXYp
	zBcPSXj0kA2S0YcCpLuIwL34u71mTzDysVMI6RWmnrkiFmsNpN9xdG158dwcrcktTW63py+1eOo
	wY+rSiegw913XliswKSHRO/oRntWAkoUZj7Iwra+AdZo5yr7PQHHsBmyse6TUR1ySOw7lgLoTFp
	j6kos8JC/lREcSHEYFnVx9ZFTGf25Emo9VcNw3BH2CYMPZaBXr5D+yI3GnoI2BKLp9rIgHnLEVH
	p73Iv4VR2vcVhMwUHyLRDCnpEiRTpUqWw2i9Njz/OmXXcSfZJl3gOpAhOss2/KvRu63qu74V0Wg
	pmoS3F7WGk7kv7iZ4emg3YFjuvaVRShQ/W7w9hRXkmbguuyxrcom80O24snml3e2AorGWZrfN8R
	mENwTQye4bl2LDrA+wtT9H6/WAzJl6bdmk72FZioKwXJF2Hep+P33gcFPWL02PzdDBeq9GnTUHE
	Sk5vzSdnUzxKduiEbWHrd/WnfK7GftRCnXxg4JZuFqJasG6U16e3Dk/03NpmSjrnt71pJz0GM9m
	Z0EKwMCH10duj4W+3G6xKaVdqtj6OLXNELRHmj4q1R0u0IRHr9x+k4DBTKOM=
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr129022395e9.9.1797636994310;
        Fri, 18 Dec 2026 15:36:34 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bda3704aaasm104517395e9.1.2026.12.18.15.36.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:33 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 1/5] libmultipath: constify functions in wwid.c
Date: Sat, 19 Dec 2026 00:36:18 +0100
Message-ID: <20261218233626.584268-2-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218233626.584268-1-mwilck@suse.com>
References: <20261218233626.584268-1-mwilck@suse.com>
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

