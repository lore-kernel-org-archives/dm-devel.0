Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606837;
	b=p6iTEOOnQlpEqRrFdez/gXU4T44r/jlPh1zTuEMbiVCyn5NjGA5xRu8I6Od0vI81afwW
	 oNXM5Y/pDOQEc8ZPIPexJg2uYFWJxHGlg/Uf9nSiU8juWFb2vdzjderVISi8HY8LzdYd/
	 JOM2V2yBe/TzLM/5fW+RG/KupZ5GT5puIAC1R8kpAV+pDQ+JSsrwzvzRzSzXywbguW0CD
	 sH+Uuy+kkwJBjEXse2sekvZmD4JvVYpNyrAyHfN3CFoSL+SJOZAvF+Nk6Rxn1ywAve+Hp
	 zd3rtL2VyfyIv/VxZ8FSnfgMOOANzTWxlR/kvAF7CUE7BBJzMOIt61M1rlErUg1R3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=CVmSucTSubzoFFxi+eZ8ZTmNWX0vCKbEUSzDIVDHAmY=;
	b=XLMDpXP1pncP4PUyDsXQpRTn1UkVB8y3yvDI+v1wAq4M0WuZfzS2lQdQQE8/HdsZglGk
	 VBopl8qrJDEebK4IZSM8Q7Kiiu8g4xgW+rvdwpkxu+uo4ecOY4duGW1sSrIFxxp12ocrP
	 /TkXKCdtflDAkpDpwRha6tSzaC+XcP90Cg2iGSK4RA2yclL/MkrkM94aB3vK0UHE93IND
	 6Pxd0Ugyh1oje3NYWBk7PyyeccKJHWOUv2p1UJLU+uYoXFrEZgfMpmpQEkaUtfFwWid/t
	 ASsBFxl2g0t6HlvcgfcVN4Cysh3zpjD0aksOhjW4EbHYNnscLgzT5Eq72/hMuCUf0aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhlcqosR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D92C60A2613
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D92C60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhlcqosR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so420735e9.3
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606830; x=1798211630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVmSucTSubzoFFxi+eZ8ZTmNWX0vCKbEUSzDIVDHAmY=;
        b=yhlcqosR3w7RF75eYHumm/n8zrsElhUnlhR2xTAYYUgsnk2zlH3mPdr6qq/l/Ec1Ux
         0NdW3tK25l3POUkasMoZvSFfCWJSJAeGs069uJnX+4SAGJzF5R25t3Q6RY9+LX3FH+Uf
         Z+V4d317widkRO4wAmNeew0ICl66SosKcKbT9S753Gv7a068XHUTgZQKD7Beyut5mPf9
         6xgigXuHB1D4MneYsLRBTZnoLKNWLhPKJvmurn1VaFhjU5Y6ZEoX0/l7uxZplHXvJQrG
         /BfQy8h/d1epH24xoyydsIlbfRSsalGf9RE5B7sWX+sEySTPvfcFu+2TCJuILBlM9d5I
         KCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606830; x=1798211630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVmSucTSubzoFFxi+eZ8ZTmNWX0vCKbEUSzDIVDHAmY=;
        b=q0RDaXmJeMd4KwoTXbwEGuuqyNtiphjAUnoUAVBq8UhSic8u1mPYGigYN1WM4oNZNO
         gpbxXSMHvvE3SX+cLQvlDqkB/ByF9wdmZmKJ3Mi8aw8mGIukRn3qWUOw3bVd+EDxqlvB
         2J7WixvLSmeDnZz2Wtp13ntMjL0ITebY9KjH3fZRVbT7FORuCYaqXno5Gyw/Uo0+QViP
         N0nziwZLFj324WbzMLQaAmtVAvYML3CIQYcVsYt0EUhfXgdhmFUjwFCgNWTX6FOJCZ3D
         kijmP59zsma4zZYhbpnnlOGURzua1ZUriFIbeuoLacKXQsOfCLPkoY3CGBkL3KrQJgau
         Iy8g==
X-Forwarded-Encrypted: i=1; AL+hErHFwT9DHA1tNwWxLQS5NbCu/S6ZRmgSKtkci1JAtMDjynsqrBhmIIieelUvL9TXAJdBU3heJ1bdJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLaaHQ4ZpCjhNjDzrIYunQsJqMafKQ+t64Vl+WMIhYrVm8IskW
	t+jajpDChU+wdZFaqMa2Di9dXI4VP4z0Ov5Fa9tancvKGbKLsbSz44E=
X-Gm-Gg: AZFdTZeUWk9ilZF4GOJ+hRtYKVAgldENnA8pEe+2WVILWZy4GCIRkqgiGT/sOJlg+Ou
	/XJvqEXGHKGVa3OrkqOlW7SEJOd4ssYnvQk6mPxd4tDpN4DdjETrGgaGH+LM45VK2Euu7xjkRir
	WqjspDCepNImd07r7Bk19ErMonKvsn7OfD9wvm1OFYCNRn9bpsJrEDqIYbatg+n/trD3QFP9jGb
	P8SkIccYC2ZsyLJD8F1jZ9R4qwbKTN5InutH8FTduTDZSqzwJN/Vsbn/+gYbqM30/1HI+j7YSL6
	T/vPSoHoToop19EzTWG7TBczW8QgPnaqJKEFpyGpmRS1D8jAi8UHL1WtxWI9QXkKKVH86BZujI9
	3k6UUTnonBbhMu5/D7WbozLLSgakze3KM/iYr/pgSIlU9GZO6ovokGXZJd3nDZdIYevxgkInuhb
	W2c6BBEX3YYQ4LX+++LnhI3VCt8IcGs3tnS38bpqxnyNQ9Gq/Tvzy5ORgYLv829sMOcngBx3s8Y
	LXE+qZ7XXqfTo0xzz8w55G/oW0Z/V/hOI7bcXkiicpIktGHUA3PhWoQk4HS+5YYQ7g0pUVO3UQ9
	ecDuKdL5Bvwsh9rCLuU39q5YUmRR0/pUd3LCMMaydpM7ebazpZB/Khhrr/q59oDSJTLkWV92thG
	eQypSbGFp08aInVU=
X-Received: by 2002:a05:600d:a:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bd9e0ab2e8mr77793315e9.1.1797606829920;
        Fri, 18 Dec 2026 07:13:49 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm52549745e9.1.2026.12.18.07.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:49 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 5/5] multipath-tools: hwtable: add Lenovo DSx200
Date: Fri, 18 Dec 2026 16:13:33 +0100
Message-ID: <20261218151340.13534-6-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218151340.13534-1-xose.vazquez@gmail.com>
References: <20261218151340.13534-1-xose.vazquez@gmail.com>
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

Models, based on Dot Hill:
DS2200
DS4200
DS6200
S2200
S3200

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 libmultipath/hwtable.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/libmultipath/hwtable.c b/libmultipath/hwtable.c
index e61e7ab7..9b6d6d9b 100644
--- a/libmultipath/hwtable.c
+++ b/libmultipath/hwtable.c
@@ -829,6 +829,15 @@ static struct hwentry default_hw[] = {
 		.pgfailback    = -FAILBACK_IMMEDIATE,
 		.no_path_retry = 30,
 	},
+	{
+		// (Dot Hill) DSx200 Series
+		.vendor        = "Lenovo|LENOVO",
+		.product       = "(DS[246]200|S[23]200)",
+		.pgpolicy      = GROUP_BY_PRIO,
+		.pgfailback    = -FAILBACK_IMMEDIATE,
+		.prio_name     = PRIO_ALUA,
+		.no_path_retry = 30,
+	},
 	/*
 	 * NetApp
 	 */
-- 
2.56.1

