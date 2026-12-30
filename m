Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659906;
	b=XmnhFfrDRQlZBfGMZSmbV9Iri8Y9y3fztcHINclEgN7luEud+Og8U/1G8aKSlhCZzae9
	 +y/H23CWkprYybyS1k9dUxJ+ZxUzBimx0ERzZyfCY442qrn/h1wOG8VZ1/uY2pQQENeRs
	 JsLh2BJ3H50FnawdRRofpXfCGd1SlIHkW7w0rj9fr2PNoanX1RVPR/b9tBdIJyyGMLQSu
	 X/Asfm2tvu2PDVhbdXgJZlSVw3XJmB5mUMQhHCTHcxcj7l3XPdogiUisqqbLcNnZsM/0E
	 RfX/H+x0rLbo4ti1bsSEAVodSMmMadQNI0ACVTzTeif18GXXZd4fm8WOcyJ9xYRjXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
	b=bV9YTz79qAt0gwU7UdlEFwlNbhSt9Wi8CEkpoorgSdvLTpWXTIpOBk7WB1vT14Tmtyoh
	 r7BuemunbwtC7dirf/HrCt1137qkAM13cpmTtsncCNZwpNNL74m1sUhUlDxAVHnErv093
	 UYssHHp3DYjC6I1k+8S65/TRes1L6ScoWwHrkjfNyJEWaEKg80KDVdvFdKabE0mKLw9zY
	 +P/EbZO94lfQzoq9WB5Y/6gh8BG42Mge6Bnrj2nSSOOs3vYWSab8mHdy8WYssujODRbvs
	 yMyOzeecuYQabt3Ga1QTsorb9dvn4xNxkjUmjZjP7/txp2+Bx3GIh3no9DP5vOkINiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaVbcahN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4263606A685
	for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 19:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4263606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaVbcahN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf40abf0dbso1795675e9.1
        for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 11:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659904; x=1799264704; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
        b=uaVbcahNXQVTkbEvp8UsjJ5BRTDx8aakRimrt5Eqn1G1GM/zPx0GIHswSmSUDkRUU2
         pfM6/DeeEptHNX/cNMSGt0x7dKYnMycuA/RyLxjsaS0P6GajsT+H5KfwHReQxLZRZmvV
         NWCFFj2BqOOhvIFP0FNg/RHovcZ7ImcdvgQuLqiKAU166vRjSWsT1H7s//PxSKq0UX6R
         b0nd0YX2sGdYxftd9SW8VVDq5divLANzRjr/6pYG8e5yoXozrSDUqcCaTo2mmVyWHBv1
         CDk2dJM7ar/s/MyttF+dEdNZzsQXqoAJAuWyP1lipqvNZvAHMBdPklNc22xaaK08ZUSu
         0nWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659904; x=1799264704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
        b=ana+AiD8WTfaZkmiolF7M4tsLiV4h4AZ3JXq/qZflnhwruj/ZQBIZ3BiQt+HX/HdzU
         FghEV1PSthjhpz5bQloJeYC/aY2bkIjQIUWg+fM4BjApquz/N+5JDWicbzxLWz0yoADp
         bC0+45kxi0avQ42CiB09XP2jYqRaPlm6uglkG2UqypBTnbLq/tNvtA6MewEka/gfOWEA
         8y/36RzL3dxTENF/iIRYolO1mo4vTGjtuHsn3vdUn8LmpZcq3ky5qp5d+9JkAdHCl6eG
         /TysyRvI0qu8FHPDVQMEw5RRGOgVUZqNalMWV3CGMmCJH6Vg93N0sE3VCqVydqtmW00S
         tifQ==
X-Forwarded-Encrypted: i=1; AL+hErH0p/puGdbR3r2v3NPaXcYvqvXIvmOaR5y1jUJTWVoIHluqSnW+WbC8bzPTlqwyPLxQgw1+TETYvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGpu0/VujtIg/vb5sGM9vM7tWxeBO17AOnKWe5th1wAaHBgLFW
	A3SKo1M18z3jaEmeFyyQvo/287PmET7HWS4swQpyEfbqfMWoWbD3HfI=
X-Gm-Gg: AZFdTZekVGLREvMGk0zRpbpOHGXG/9V/wGTinF504uVPulkhOHRmDOFXhP3pc5Uornc
	cVUzBTxH7Lk/E+Ntt+f0nrASh7uHhgCTgEi+K/DNahMhpCts2KPwueIV/a3pDnTZo0AGUUQe+uS
	Z4NeA4MDZEEcwB5c5eA3Oqw5eCkY5d2uL73IvZvZA5B3hPCnQaXXxm7OMbtWqOhTaW7a+errHqo
	Kgry2IA3q10ZaiCabMjHegzsPZcPRw/lmryotoHvYXEV/+K1UIidGufqMDO64Y2qEbJItwCzlSm
	U55HXg/lOJ96dhymz7ZGnHiGVvpvV5qV3THSCYpX0iUCloha483HiYhdWRAGCQ851oCiYhRo9GF
	xwh81n059XVXgfysx4bpJbL28kN6UGScPq29hbjwgP5HYvtb7nMkIUDDfMYaepzHjpZH/nf7TNb
	7pN44qc+E8JSmXgoqaZklZbTRKd45ioR7MpzQmL8ZoblqMRVsWaV2d7Cblk6TG/SXv2Uy6ixBtU
	Zvv69PhKIX8Qkj0VjohgJdOui8gT7jbabbm4rvlWu8vXQgg+7dzZEoK0wj+G67IWKzUx/Ryalhr
	bu/JoLf99U7bjy5RLhePwPl4yGRYjtpEOKEur4CFnUjk0bcG0SFcc+aYF96ptJ83PNkeecVMAi2
	i702cVMYyvKlxCgY=
X-Received: by 2002:a05:6000:4509:b0:4f1:7111:14f9 with SMTP id ffacd0b85a97d-4f1711115bfmr8279101f8f.2.1798659904138;
        Wed, 30 Dec 2026 11:45:04 -0800 (PST)
Received: from localhost (28.red-83-37-247.dynamicip.rima-tde.net. [83.37.247.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm76696823f8f.40.2026.12.30.11.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:45:03 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	John Garry <john.garry@linux.dev>,
	Guixin Liu <kanie@linux.alibaba.com>,
	Daniel Wagner <wagi@monom.org>,
	Hannes Reinecke <hare@suse.de>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Laurence Oberman <loberman@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	SCSI-ML <linux-scsi@vger.kernel.org>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH] scsi: multipath: default I/O policy to queue-depth
Date: Wed, 30 Dec 2026 20:45:01 +0100
Message-ID: <20261230194502.365389-1-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.98.0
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

In SCSI SAN environments, NUMA affinity can be missing or uninformative
(NUMA_NO_NODE or virtualized HBAs) and keeps I/O anchored to a single
selected path per NUMA node rather than distributing load across multiple
paths on the same node, while fabric congestion and controller asymmetry
are also invisible to it.
While multipath-tools defaults to service-time, an equivalent in-tree
selector is still pending:
https://lore.kernel.org/linux-nvme/20261026111019.3724465-1-kanie@linux.alibaba.com/T/,
making queue-depth the closest practical default.

Cc: John Garry <john.garry@linux.dev>
Cc: Guixin Liu <kanie@linux.alibaba.com>
Cc: Daniel Wagner <wagi@monom.org>
Cc: Hannes Reinecke <hare@suse.de>
Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Laurence Oberman <loberman@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: James E.J. Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Martin K. Petersen <mkp@kernel.org>
Cc: SCSI-ML <linux-scsi@vger.kernel.org>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 drivers/scsi/scsi_multipath.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
index 58b0be88a952..dd84a8429ae0 100644
--- a/drivers/scsi/scsi_multipath.c
+++ b/drivers/scsi/scsi_multipath.c
@@ -61,7 +61,7 @@ static const struct kernel_param_ops multipath_param_ops = {
 module_param_cb(multipath, &multipath_param_ops, &scsi_multipath, 0444);
 MODULE_PARM_DESC(multipath, "turn on native multipath support, options: on, off, always");
 
-static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_NUMA;
+static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_QD;
 
 static int scsi_mpath_set_iopolicy_param(const char *val, const struct kernel_param *kp)
 {
@@ -76,7 +76,7 @@ static int scsi_mpath_get_iopolicy_param(char *buf, const struct kernel_param *k
 module_param_call(multipath_iopolicy, scsi_mpath_set_iopolicy_param,
 		scsi_mpath_get_iopolicy_param, &iopolicy, 0644);
 MODULE_PARM_DESC(multipath_iopolicy,
-	"Default multipath I/O policy; 'numa' (default), 'round-robin' or 'queue-depth'");
+	"Default multipath I/O policy; 'numa', 'round-robin' or 'queue-depth' (default)");
 
 static int scsi_mpath_unique_lun_id(struct scsi_device *sdev)
 {
-- 
2.98.0

