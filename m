Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580382;
	b=yFyc7BRobiINgdymtObObxsz8UeDAaatpjxoNnGb59z61gTNrTnhCVlqBXWKzYCq2axu
	 9qT8VgYpV8UlcBUzMkBi3o5bCKHwz8IWe1tQN+xNC6OEfKodE/euxRnrm8zVWNqD6flDa
	 MHGH63+czmrlKDfeKi0GUzpHOavZZdelWdNi0wnuxRPc5NGy4RmAQxbX+wOFFMpph+u2z
	 YFeL+VMpEQEkzjgTMbpfTmPxh5+NKAEVkZ51nTw78Q88nKn001Nk1kWClWrpcLJajMa1Z
	 K6clwo56MoS8vnMmhh+wicgYA37+6gDSkVxokGL5MjZWRCEdoCnbPOttgzvSfaLIyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=yT6lknMvTabiVfLvX3cwuUOiQs93RG+Dv3PlmRiEpwM=;
	b=3juH6QlVAV3PQVykazV86FB6MhlIPufWoBTZzNEY3sok1bJGd7q/jWfe1C2UEPl5g58a
	 VxBYad60DyYP3p0mJWlaKjD7UVcMRrkKm1l4a+sj7H0GKMnblXWd4itiK94nel5y1h7GI
	 oTCx+FQbRG28n45p/R9tWDxv++N0gFFNSgI3xPLIAJAQUxKYNzCjqPg0FslBBDMTVJK9z
	 OjVRhkjjqeiSwqQP3TQRPsJWV3ImfNaIE+ZQL3v0uxClmqke/HqUmWRzcdynra8mpOu7O
	 CfL9Mqk6XaFScTK6c9GjEv2VMdCVrTvCAIgXXjGjf8BMXcKNQjwPfB26ctVbhwr6ylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xbyc2jHZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC0606A31F
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDAC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xbyc2jHZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so298089f8f.0
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 10:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580380; x=1797185180; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yT6lknMvTabiVfLvX3cwuUOiQs93RG+Dv3PlmRiEpwM=;
        b=Xbyc2jHZFTQfUcY6wDSDs3HDs0+3NxIUrRngDYBsPzqT7kl7XUaZ7XvrbLcRsrSY+f
         ahFlGzZsuP28fzx4Al3ajI4NfjN2sYGQH4tucqkHDok2ruQdKz5PCoaCAx4NNa9rb5h2
         wua5rfZGiBqyuOGsDk0l3pqH1tPQNJu2lcE7z5eP6KXgdIg2pVdo79XWM+HnGf8VOH7M
         9C3rp56HlV+CawcIuQ+gbJO4EMQguctoWUN7o1p8tOx+El04EBq5wzt7Ejl1mH8Kw4bi
         dDUoSa9Q3HWTTV8+2pWJYhEl+cR3scNQkzLnpcoF2I5+sfbxK09avbQJyNjhuQEg4vsl
         /P6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580380; x=1797185180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yT6lknMvTabiVfLvX3cwuUOiQs93RG+Dv3PlmRiEpwM=;
        b=eNDs0wM2nOHc4oqre4FuSOHcuvBtpspDa0va4O/CvfnriA5BPFVJwXAiYBR1nR6ZQi
         q0e1JmtfCpIdLfJLBrp+b8J1B3oGSf1BAsRUA6Y1s8O6s4QPv41B9uktbBNngFvwITRL
         kH49oc4N4RS7/nnWd8REXIJnl2jrdqz/QwGItb/4nbsMYkn4SHdNxocd4M//ll3+1TXt
         F7GGc1XZlT5pVXM3i8HmtJqh7ogt9wNtND0k5eY0oTG2fzVPkxUBHITCDRw+FRVtBIwj
         p+pvrRE7hEHD+BS7GCbzgU+bF8e640DfXrOySkS9JZVG0PeNvcdfTJH2c7Y/glG4U2kc
         Neag==
X-Forwarded-Encrypted: i=1; AL+hErFacN06C3ZEVT0K7ybnbSROyr/hbxENt3ojWK+bbvuS4Y7fqV/vtZinrzVA2DiNX92sgt9lHrNKxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8QXFGAwudMyjqtpGDmj/KxVWDQVfeGM5yRHQDtMasxzk2xz5c3
	0Gy6vl5a0Nng69ehtRDOCv1g98oYRvGELqvQ2eR5vz1OqtBzfAP3uGw=
X-Gm-Gg: AZFdTZc33cFbdaMthBUFOq/KwDSji2GYqwBvRJ34wAGKHYIUu9kfR7iY0usaOZYCqWT
	jHS2jRwtaYZXw7csaz7VTAh+reBKN3GBfHF8n9S4gBWlJS1lZmrKHt+EjIJOjwcmjsweeoOKqiS
	WzHxw0+f80WigSJrL+UMQE30cvhovE2et+aJqhVHCuqiXDwEwQ1pGImqHb+ygzpJtdbdXOMlo8C
	Low+gThGdTJoBUh0s2ItlwBPRg101uiBqa1QP5/agwLkNHLnyTctDM7rAMPO8DOuxStzbPOmecF
	tMN94Sn11uJHdTDWt7ypaGM7QtljN/e2+tlIRkZm/GwwvKROmzZR6VZReB0IpP6FD2r5aLWMSLq
	eJDct9vDiDpHRkDmhp9P+ITLJyEwlFl+emSCRUyFA/1ZvurSebcWG09NqNJ+2s0yKvO86cOoIiH
	WeDPKN0HzwFPJuZira4H6sBPQ8yoIErK9CxSg3u+yGDw+RqWqb3y4GP1cBX8XtKgTVobDnfbSMx
	J9m6c0jgLM9r/DB9kDaH6J1TUe3UYBT+qRsrmqn1Y2MgHJiOIYwq/zmmaWIZKBj//Ch0oZclepb
	nGtcLRU9AbhG2WBujJn2ynQ0Z9fYZumqbDTBPeNSeg/YGy9/RT54RZmb6FdGekKz/58s
X-Received: by 2002:a7b:ce82:0:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbf101fabamr76573215e9.0.1796580380344;
        Sun, 06 Dec 2026 10:06:20 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm213006195e9.3.2026.12.06.10.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:06:20 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 1/4] multipath-tools: hwtable: add IET/TGT Linux SCSI Targets
Date: Sun,  6 Dec 2026 19:06:07 +0100
Message-ID: <20261206180616.14231-2-xose.vazquez@gmail.com>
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

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Tested-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 libmultipath/hwtable.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libmultipath/hwtable.c b/libmultipath/hwtable.c
index 47d5fcb8..a290ff81 100644
--- a/libmultipath/hwtable.c
+++ b/libmultipath/hwtable.c
@@ -1081,6 +1081,13 @@ static struct hwentry default_hw[] = {
 		.no_path_retry = 12,
 		.prio_name     = PRIO_ALUA,
 	},
+	{
+		// IET (iSCSI Enterprise Target) / TGT (Linux SCSI Target Framework)
+		.vendor        = "^IET",
+		.product       = "VIRTUAL-DISK",
+		.pgpolicy      = MULTIBUS,
+		.no_path_retry = 30,
+	},
 	/*
 	 * DataCore
 	 */
-- 
2.56.1

