Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580385;
	b=cz2XGpId2wImwbN0ooizhus9qp+tn0fwPdDRkNInGxZzdxjxYatkQZ6G1tQNAJuc+r+C
	 l8zQIq148PVx4xPzhS91BdL76SFJOiLPnk3xhl2+MXd+iPVNEdcJa+4ylhGFvyL3sPO34
	 EiddlOpPh+qtUiDi5KGnk4cQKRlMYvncoq9MDxX1NDf9ywOYmwcukkGUcXTlsrU2xIFne
	 +VDhJdjaIWAgMQWSl78AHHsZL7aLXVFOy+A2a4RHY1Et+1852gp2tdqG9S2cZ9ctqc1sP
	 T9BTps2wAYKmsxf4UHRa3/NVLz9MlmBPmqA4R4JvD0+Fzno40m46DyG/+mIfBAl/qjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=hqg+SV5Hdz7i0in61c1+TcGoqy8otlkkqS/bwgTuUQA=;
	b=2YwPOfgWKkYU3qen9xOBPd3Gb4htrf+IXKI4F/0tMgC5kPDKVtT71h2FucZeZfrgOnqr
	 gCoTVer+nCGdREo8tsLts/lXcUGofDI3VWA6OP9RWs0p9YgZ5hHWs0C8sG2/VbLDX7YsA
	 3SXSd4t3lNR0XWmmZelnS1mKu+ZhC9+xE7pg+Zom6yEGpt6/2z4824aHwdTCM6oglp8RL
	 xAFVoLUEqnbSo3rG6dtHm3B58JnGrkaqgjLA/S9shDdgUKU9a0i6LHrfbzU82XhmFBi25
	 IgLS7xvu5tSeQJf/OlpVjGL9hYKPxzIEaCqrauZlJ4jAx/AY4FEDimExa/+9SnI0F9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=silCm6Lv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7C7606A324
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=silCm6Lv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49a357e48a2so208844f8f.3
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 10:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580383; x=1797185183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqg+SV5Hdz7i0in61c1+TcGoqy8otlkkqS/bwgTuUQA=;
        b=silCm6LvoB5uKWph4o1xW/us67tgq0HZg6wHrIsDbzMEp74h3qnbodpieSWa231r1o
         P0Fo2wIw5a5M40nJ/r/HAUlDu7pKBo7lQ2/flqeU+HwRH1Jhfj7SwU9wzoha9rKaNxqw
         /Bg41W7KlBSuDplUZllt81FFdjvJZ5VHbqTO65xbuL4nmuKk9XNiFjTqSGp5EeGctHP7
         yMsw+sGaEsDvfRqorq5y6L2n3FhNGBNigXck72hqQQ/MgAYzYii+VwspUXKs+D/44u2P
         FiX0C3nMYKtNUhR0WkFnbS9rp3sMOZLbpE0DsYc618s7bnNJyIBTjEeawN94gp6kdfyG
         smEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580383; x=1797185183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqg+SV5Hdz7i0in61c1+TcGoqy8otlkkqS/bwgTuUQA=;
        b=Ruk/0ybYA92IX7yCoNdtOh9FzXyTakWzBSAUjcRQV3J5Sw4pGhUnzdGlxRvxoJCC3o
         Euxke/44M/DqqHPPCV8gvbUGc9QGvhujIPWLIR1+WBzqD5EOXOC+iMlOx5jpwz5NLkuY
         7nAUQgUd0JSptSSB0uR19BOem3ONZ5CarxNHnA/RqU371E8vNEagsCjZrEmFwq5eyikq
         QZMkyD2sU0mf/oxecPPVKN2OT0Asj92c2MaN/J0ovMutGUz/Xp3Mrr4elyDdtLkerQL7
         LrmRFQIFWeuipgeEHDeBwd+u6D2ifdKiR9k5Rxgntu+x3ok98FqyEJ3fBxwbVZkNbET7
         PNGg==
X-Forwarded-Encrypted: i=1; AL+hErGCxzXEx255X/U6M19+3PzksXYQtFSqEONyil7NDXnvwM7X5oN+q1kbOJHpMsca+E6uutoqMtMAiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGB+fb3pjFmHx7RM4BbNeI4bSwuLYAkOhzHqQDg53DtGG5CHvKJ
	7z/0LspdvcwaV0COd3Las1PGCLUYFkZUv/lpI3is19pKWmefm8uz1Vo=
X-Gm-Gg: AZFdTZc4MDb52ExAjz9WYi+jP8yoKmHximHA/R1a+PTXJhe4UKjbyreaFDkrMZrDKVC
	Sdpbb3Op5FSj8H3PUq/xgqc8UgprjAg+mUpDc5SUzH4WdO94VpVi+dxMbdNw5hlXipMcTjULYLg
	elXYww0oJQ1fywVBaSHpkrrcSXFjsGTSrxCplXT93J2k1RyGk422R9u1jndoEHMB0TfulB+Z1MP
	ewDUwJUK9BQrqhWfZ/eAq7FjfwTABLHrR8J6KTTV4j6K/0lr+Oo0g7B7oSNnlDbeXxaaiVXLy7R
	MHTndDTh+ixniaZuPNxTXsjx6W+p6eIrYPfl92fd9zd0RCZ09mVTyvLyB5KgwU8+G7CBf0aN/8D
	NEAwPQgG3y4mBECsZupE9QQSd4VA4ekJ+XIdftSa1xWeNWuKj+mkCAn6tQ5mq367NPby/0pkquW
	9JG3HKlbVMJHuli6KQ28o50M8r/awrQEjPdmnDdckUzCDRfGF/rlAeJEDRIldh0jWrbseKsJTit
	9XNSF9B0MLd+yfgGGUk8XcbKNHcGhGbTIia9gk0awDNmcZPGYPS0o3i1MzOevx2p9M5kPvx6CDu
	2iHSqaIFCg/IlSg+osNeV2EIQ3cOJaUkjYDY1mMXM8OG8GH1GTpY9IcSSCWjCd0V4twr
X-Received: by 2002:a05:6000:606:b0:4a6:d298:832b with SMTP id ffacd0b85a97d-4d431958e24mr11310409f8f.6.1796580383497;
        Sun, 06 Dec 2026 10:06:23 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c00sm14711219f8f.5.2026.12.06.10.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:06:23 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 3/4] multipath-tools: hwtable: add and reorganize DDN EF Series (Dot Hill)
Date: Sun,  6 Dec 2026 19:06:09 +0100
Message-ID: <20261206180616.14231-4-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180616.14231-1-xose.vazquez@gmail.com>
References: <20261206180616.14231-1-xose.vazquez@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Patchwork-Bot: notify
Content-Transfer-Encoding: 8bit

The DDN EF series are rebranded Dot Hill arrays, models:
EF2915
EF3010
EF3015
EF4024
EF8024

Unlike newer firmware versions, older ones do not support ALUA.

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 libmultipath/hwtable.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/libmultipath/hwtable.c b/libmultipath/hwtable.c
index 641dd134..a6c1a06d 100644
--- a/libmultipath/hwtable.c
+++ b/libmultipath/hwtable.c
@@ -284,16 +284,17 @@ static struct hwentry default_hw[] = {
 		.pgpolicy      = MULTIBUS,
 	},
 	{
-		/* EF3010 */
+		// (Dot Hill) EF Series
 		.vendor        = "DDN",
-		.product       = "^EF3010",
-		.pgpolicy      = MULTIBUS,
+		.product       = "^EF",
+		.pgpolicy      = GROUP_BY_PRIO,
+		.pgfailback    = -FAILBACK_IMMEDIATE,
 		.no_path_retry = 30,
 	},
 	{
-		/* EF3015 / S2A and SFA families */
+		// S2A and SFA families
 		.vendor        = "DDN",
-		.product       = "^(EF3015|S2A|SFA)",
+		.product       = "^(S2A|SFA)",
 		.pgpolicy      = GROUP_BY_PRIO,
 		.pgfailback    = -FAILBACK_IMMEDIATE,
 		.prio_name     = PRIO_ALUA,
-- 
2.56.1

