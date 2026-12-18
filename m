Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606835;
	b=RKDk8WRgd6bDe9Sn6i85uw+M6boLi8RGeAFp6ITuywjjwhtgZRJnsn3mhk56Uj4e+mwN
	 0ND9GehaX//4k4unDEa8wxdyosS9aiDhKPuzMpUPN7DRNGGZ9X2lFK06KOubCB2buK1+z
	 C9E+Lq9fdcSOUEViXInuVo9x51HD2VxQirJZaxq/QGO7fK86RHWXKoRFiZGMXygts9hs8
	 jPm7N7bbH/CidR5UawH6PMX9UNVchBCUi2yemQ9BeBBUbGlGNoJ+XKIiotjo3IC1VDdMT
	 3NF/mG3oZbRzN3+szW3ebImculKYK719mla5TnN7xS6Gz+b87E+FkDexBjFYiLMgFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=6BKybppUoza9iMNOcO6cSjW4Lc1Sx+84Fy+MrXU6Ev8=;
	b=SbyDzdFM4Htbg7mjKHM69UK7kNOqnKx54dkroBf7Q1V6neU4CGx4EhYwDgG9BilFAs+6
	 JzBgmfqO8+5kVJjK9gcc3EjtHFaoIZGXxm5BiPbLQ9W/8ZcjoC/uPu72V3mPZWrrCIiwR
	 HiDrM3oYDE4AZCl81XyN3+QAvZxeDLobMagn7raTQBWP2L8CFN+SNmz/CzCuX9ln5gOJX
	 3RkLTTnEjoozwzjrrQqoCVbBUzsTL5q2v9pW5k2TcYRdy7alSYsGPpW5HY4tIGNIx/SBX
	 s0nzbbL18c7/yqBGbyil//dZSTHBePYvrhXpj54IikCcTtgyNGp76bDngc9b5U5ZGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1O5Ofrg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83107607A937
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83107607A937
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1O5Ofrg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso2039785e9.2
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606828; x=1798211628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BKybppUoza9iMNOcO6cSjW4Lc1Sx+84Fy+MrXU6Ev8=;
        b=w1O5OfrgGzNjt33I6vs8YpHhrF4zPUKGfQ2GGEJ06hUA9h+ELwJ+JPQRzYiHUnoS+R
         0TqDt9S7S9P9YguNrDtbOBejXD/F4zbTmlKmen2aidLnGVfMU8I2hgw59En/4b/Xwkvc
         i7Vu+USxGgwzvGbJ4qF9ImiLHUj+NLDOfh9RfyS4LjjPKxSXl5zp0Re6ueE0Z3fL9Wf/
         aqSpoYPju/9satoJB7i5gytse3/o9UIroz10nUDfO0XPtQj8E6c8lJ4Xuh3/AHM87dzY
         wTNTBOSFqBAHd9zkg+KdskEJnQ3hJLT61OkhmmlyRewgPjH3U3xAVKIC2AfR5nBymYDf
         EYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606828; x=1798211628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BKybppUoza9iMNOcO6cSjW4Lc1Sx+84Fy+MrXU6Ev8=;
        b=Aip50YkwOzGa0Y3GLjU+I3Y8OXaZpCFCv3pz65Ggoa181Ix1bY9wJCT3LhLRbHFjV/
         wPcRXpOkG2rhC9NYS+q81mJfWPWZW4k7jd9rpHLvwtYoJdHR5kLWw1PyLIVSOIwdiuMH
         0EJ8v6iTZoniRKrnp9ve84AWvbFpHgjmqBNbyD8QkbcYxxaicjybMCDVagBbTKo8YZcv
         EU0F0ZLc/ajaxnfiB+Wysm6mnNWB0dypwvGzQUEPp2oX6q66Xg49iBMYJmDl5T3syXQR
         6NzOXwisj00Whp/ckhRuAwTmkNo5sLzCsXev8XI2SMGjJM4fkqV2EtF/6z3ZuqpSqskd
         kSKQ==
X-Forwarded-Encrypted: i=1; AL+hErG7eSTtfiMLcpgYkTaATNCRScPcwD/tut0ND3/O3CjcPq0yAoFLWjskNDL0Antha93gK3AB2R1dow==@lists.linux.dev
X-Gm-Message-State: AB4q+uGP509gGm8y3ilG/1cm7HoLxtff5Opono+wLaJehAjH0SP38psI
	pU3YmjWzi9yTr5jf4DgP2SEAHfNlJVeW1M1MD0jMPdYDOEXNkHnzaKA=
X-Gm-Gg: AZFdTZfvLlfJvnMAOzORo0W6vYLOI0NRxelBslnhpdN1KhlubVMsQbV6spoxqmvd2ir
	vnjgJcIBk6wXDtq9v0uZMJjZjDJwpK8ZHToA3kvzXurZa2nq2RPtWuKcA3UyR5NWHDyc50g6n6H
	hMiwNVVfb/GDAmZpC6jDzXE6wBEAcuVKizWCxnIj+9tzbWjOSmca/F2TzOeBO5Va/xamcncsvp9
	RM7LpLpDcL3PoKdxZoyqmtgKHlVjjVUPcQexJYTnr2iq42BNqakDiUKMdQsyWUa844bjZECLcCV
	xrTK1Rm/oXEw8umd/jbJmVZ24PU73D49vxSVjopKFKIsKUPrBe6D+xG9sYGuRMmJ8igJyD615na
	rqEBiagD/gf19qgGLBMKn8yfAK/a32CFFEyZHZnb7SrE1a2A3x8dTYFsVc8KHoUoGO0RbWU7xV8
	e2RYVDdRg56jvo3ObZsvTW84DjdhwW6M6ruv0+5DV1+eDh/frbufQXRU3QdNZBIcoRuwB1S4Kan
	5QIQXQ5dIVmrY/iwpvXx8Oe2vKcLKgQLFhxITOMdVqWuwuyJ0MPkAx8d42V4bGNmiMlUsnZ1BYv
	i+iE23oWwbK4V+ZPbBMe3J6mFyCwqCEENxNeg+C8P+Y3SxF7Xt+VT6CbPSSEFfkGWUPhGqFlrrH
	4dFH1nBjpclGCLKE=
X-Received: by 2002:a05:600d:c:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bd9efdc4c2mr71598725e9.0.1797606827668;
        Fri, 18 Dec 2026 07:13:47 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eade3d8b76sm17540868f8f.2.2026.12.18.07.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:47 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 3/5] multipath-tools: multipath.conf.5.in: uppercase acronyms
Date: Fri, 18 Dec 2026 16:13:31 +0100
Message-ID: <20261218151340.13534-4-xose.vazquez@gmail.com>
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

Use consistent uppercase names for SCSI, DASD, and NVMe.

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 multipath/multipath.conf.5.in | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
index f00023e0..274b4cb6 100644
--- a/multipath/multipath.conf.5.in
+++ b/multipath/multipath.conf.5.in
@@ -662,7 +662,7 @@ The default is: \fBno\fR
 .TP
 .B checker_timeout
 Specify the timeout to use for path checkers and prioritizers, in seconds.
-Only prioritizers that issue scsi commands use checker_timeout. If a path
+Only prioritizers that issue SCSI commands use checker_timeout. If a path
 does not respond to the checker command after \fIchecker_timeout\fR
 seconds have elapsed, it is considered down.
 .RS
@@ -770,11 +770,11 @@ The default is: \fB<hardware dependent>\fR
 .TP
 .B eh_deadline
 Specify the maximum number of seconds the SCSI layer will spend doing error
-handling when scsi devices fail. After this timeout the scsi layer will perform
+handling when SCSI devices fail. After this timeout the SCSI layer will perform
 a full HBA reset. Setting this may be necessary in cases where the rport is
 never lost, so \fIfast_io_fail_tmo\fR and \fIdev_loss_tmo\fR will never
-trigger, but (frequently due to load) scsi commands still hang. \fBNote:\fR when
-the scsi error handler performs the HBA reset, all target paths on that HBA
+trigger, but (frequently due to load) SCSI commands still hang. \fBNote:\fR when
+the SCSI error handler performs the HBA reset, all target paths on that HBA
 will be affected. eh_deadline should only be set in cases where all targets on
 the affected HBAs are multipathed.
 .RS
@@ -1430,7 +1430,7 @@ Regular expression matching the device nodes to be excluded/included.
 .PP
 The default \fIblacklist\fR consists of the regular expression
 \fB"!^(sd[a-z]|dasd[a-z]|nvme[0-9])"\fR. This causes all device types other
-than scsi, dasd, and nvme to be excluded from multipath handling by default.
+than SCSI, DASD, and NVMe to be excluded from multipath handling by default.
 .RE
 .TP
 .B wwid
-- 
2.56.1

