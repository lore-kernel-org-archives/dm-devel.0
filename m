Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580386;
	b=o61iHwkOJP3ifH/xGoJomFtMHRBUTc1jY+uEkaUcGf7Y1ANQMsGWu8DhpQrr9Nlu+6Jg
	 4NjfpxEScoHvU1phHE0rdj+VPX9x5m9iNapRdFkvhZOH7FKn/XoUhXSC4pYXaCHe9so7/
	 IzfKjsHWulfbUeW1rVuZAjAeefdWCn82+l9M9mZ6EPwX3pN77gkZ5jD6CkZ4cGCEwez3c
	 smv9RNyM/5YVCZEXY13Oyn9p/C0+qrF5cTM9B+llEztKrJMsyZcrpcL1femxV6y8UQdas
	 uVlOHiUpnjL7FHip9TRhYKkJmw3OQctZerX7yGLuzgrSywD5rs2Fq1JJr/WcLJA7REA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=1ieyRoI9CGE9090zM5y7VJ1i9OcqCzgsFk/Loc4j7/U=;
	b=o8RxjoaC2BzTTyeqeYD5MNfUw1T+SUV2FttELazHvCZK7p6/eBhoKaT2Tux/rHvBMt8R
	 xBWIA17X6mz7WZG3R00gn72af9g+1dqMsX/bM8irtiD4q7hhKvkK4KRCkw7STYEKwxNAf
	 /fYvC9Ih1AnMVJ9/xhxGormP79Fm985GLdnYRxrVt48lkqk2yW/PO0HUD7V5RRX8/EOb3
	 jk0r7rlp3n1LiHIavbiqePlHHhahRdItAmMqZjnYAOOHHNCPeObN8N3ixHqELioGSeE32
	 Qu0V/Yoh9DV4p0xwvzX2kWSZqnJED4wOQJuLRKpHgnO9SJbZsmLdV9w91fOPHOuoA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwPDbSCs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298FD606A31F
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 18:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwPDbSCs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49083b985d2so241994f8f.2
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580385; x=1797185185; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ieyRoI9CGE9090zM5y7VJ1i9OcqCzgsFk/Loc4j7/U=;
        b=xwPDbSCsGKwXcdcUUUXC89RyYUdMlY5c+JtPzhR6eVjsjzbUKUXjfxSScU72+jBhIq
         srnl3cNE8GCAgMB2Hn1I5l87HIoRnZwT+WTrtjquubQCLP2ps9jn3whJYjk7UJYbUdor
         sF69QY550ZMjEwpbBXkArVGWSgF131jFDGaxsSDuGXH1bivQHTpmaB+Z+vzsRfYytY9D
         6sW+L1Hosr91znJKifQrU7Odwd6zMdO+AS5HEoef5Y5BYbpmVq+Q7yjiIzLKn7DcdRDy
         IOly1DaU1rDRE9Tt8gPEyQJgcLXrJIiHas/2XhlU75aSZVcKKWNXjL1An3P2Zq3DuVDD
         +jSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580385; x=1797185185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ieyRoI9CGE9090zM5y7VJ1i9OcqCzgsFk/Loc4j7/U=;
        b=uuUvo+RNPy1tiI1+9LKk5ZfzguUQqYLRfVJbrlP1lfKfqw2rFLlef67JKrclvLUMxu
         Py35Sfc/hufVDk6dClfiEizI0zICHu9p4GodghtEqTzNzG1l8j+8UqgOXPx2udpGF7aI
         1DLyJwx67lbetvJcMgn1rCe0LluIEh5HCZmV3noKm31YSlBNf6OJKr+gHWLVSqaoKxzn
         1orj5cyPRimb+LsT2BiltqjdE5T5/Ekx3aDU3ZjeLUDAmc47hQj0IlmGAHfZ7cy4Pb3+
         BHO/eqfqR/RWC0RxFQMvfE37bx7abdKGFwPtWku5gJZBzOXP7+Al5XXZBNgkM7JIefdq
         5rhQ==
X-Forwarded-Encrypted: i=1; AL+hErHHVQhqU8ngqNLqR6yUoujJmWU+5RdfsLmcBdQYp6yhN/yZgpvz/O/5vOPKRzRZy2H6UIuoCS4ZCw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+U8A16QaGjFQEYSr3BelwTHhPEa8UGzRhRNzHTMo5oY/b34Qb
	KqTtcVZ1fulLrmXfu18tNbDpPNXIiPQ6V8DOafGFbNIJTnQNz3vHd/8=
X-Gm-Gg: AZFdTZdO+rKqbitSApj9ZfUjhBjAzhC7FKg8aCU13PL8CgfausfUwLzt1idRGwWI98T
	9/2/sSl9L7bbw2xpo0OKJMaQDUbXqJEI1IhBak+zKJZblkheTkrvsSDkZD3Iam9og4D33FdIWx5
	lphPMWXm1KlfJ/smU38w29gLIZNy7FGzpJ5jCo3RWg9nB1vtN2xXN/X4Wtu8NRPvaBBiAeyRRTO
	vYTprb5LkFBJAwTGgXGGtZTt1PHSIe/qmcRrmlJs56a+pHXHXtDSOr7vtoZxxcTJwoy6IhP8G1l
	b0jYXqf2474Iefs24v31WfcXfZreGatGuVC9gX/Aj09dzfcB+8f519TDVKRk507O8N/o1M98RoH
	+XOKb8wBa+IvcqBqeV6itL3cOYSach6kjBqjmmfxVqlZhSAV1b0yIIv7e2wAD+q7oWwMoF/fH98
	aXt90nMBgWfU64vWc5Y3M5+yBhuE9uRv8tlwEv+N1UVlj4qNGN2hziysaMmxwzEXhjJKcsn9A1L
	HABnQQdGse7SF7Z+YnYHT3Z7G1bHaGJK0rEd/+lgY1I+Jeyq2D4Z/S3gXCEDqeANbLupMMqF+9K
	jeQo84fR2yrrPaodJGG/9iapLTAxRX9smaaSh4PjN00+c0ZOlVO/30ZFsZwDSKQWymMd
X-Received: by 2002:a05:6000:2408:b0:4d1:fd7d:27fb with SMTP id ffacd0b85a97d-4d42e98c994mr11794346f8f.5.1796580384568;
        Sun, 06 Dec 2026 10:06:24 -0800 (PST)
Received: from localhost (195.red-80-39-33.staticip.rima-tde.net. [80.39.33.195])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm20191225f8f.12.2026.12.06.10.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:06:24 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 4/4] multipath-tools: multipath.conf.5: fix path_grouping_policy description
Date: Sun,  6 Dec 2026 19:06:10 +0100
Message-ID: <20261206180616.14231-5-xose.vazquez@gmail.com>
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

Correct and simplify the text, and add details to make it easier
to understand.

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 multipath/multipath.conf.5.in | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
index cbf9a878..892d647b 100644
--- a/multipath/multipath.conf.5.in
+++ b/multipath/multipath.conf.5.in
@@ -216,26 +216,26 @@ multipaths. Possible values are:
 .RS
 .TP
 .I failover
-One path per priority group.
+One priority group per path, without grouping paths that share the same
+attributes.
 .TP
 .I multibus
-All paths in one priority group.
+All paths in a single priority group.
 .TP
 .I group_by_serial
-One priority group per serial number.
+One priority group per serial number, obtained from the SCSI VPD page 0x80.
 .TP
 .I group_by_prio
-One priority group per priority value. Priorities are determined by
-callout programs specified as a global, per-controller or
-per-multipath option in the configuration file.
+One priority group per path priority value, obtained from the configured
+prioritizer.
 .TP
 .I group_by_node_name
-One priority group per target node name. Target node names are fetched
-in \fI/sys/class/fc_transport/target*/node_name\fR.
+One priority group per target node name, obtained from transport target
+attributes in sysfs.
 .TP
 .I group_by_tpg
-One priority group per ALUA target port group. In order to use this policy,
-all paths in the multipath device must have \fIprio\fR set to \fBalua\fR.
+One priority group per ALUA target port group. Requires paths to use
+the \fBalua\fR prioritizer.
 .TP
 The default is: \fBfailover\fR
 .RE
-- 
2.56.1

