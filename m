Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096217;
	b=MdcUWCzVPUdBgyZREaCi2WA4L18Ib0xV4B3mzElWRJRB+yc5Ayx/pPNT9yHLmoq4fM8G
	 xpRAlaWkXvAo96y6DnFsEzi7J5Z9J99zGuNr52CM8dDPo/RB7QR9yxZAy1UINzQMhEYcX
	 jRLCplHtpz31xEpITtqi8DY4WuetlameYGBiyFseY2ntolxfBiIaOshYHNfCVseIPIRQC
	 6SolmHYsMdFCJnhP7rbtmiioyYXdeP1U7T++hitffDWWmkkRrRdYUO/CffkWXMEukqNdr
	 o3tGbSE7VQFVGwXL5U7FVi+YbcHYFebT3C8vlJECjkAGEb2Ci8KSl7AIed1k27pol3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096217;
	h=DMARC-Filter:DKIM-Signature:Message-Id:To:Cc:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Content-Type:Subject:Mime-Version:From:Date:
	 X-Original-From:X-Mailer;
	bh=KkOY1new8V+lplX10ydAPpZ4r+kZcBj9htq9NIRfEkk=;
	b=IdajLwqBqD5Tfj7HkUZpigqiiOL8R0Uoe0NhoAwvyXPyKlH5yz9+JjRwO7exDyoIGDqB
	 zpbCfZKdeA8MmXyFKtrb9ehurSG4QQWwfwrFY7nzBGPOYSPiybCx5qHPZQwaM3UXl6z3I
	 V8uaDJjq5zZCQFSbXvkIcD5HzmXGPkspP0HeKZOo+EWWJp+YJ89Lya0pI0AHTdnMsvIaN
	 cr56KuMuR72Cs1/1sjIKYVV3X6TD1rEEERkbbjKJxfvgmG8L2oQ+Tj43/r8DYokxTU0jr
	 CcH3Y1d2ntPn+BSlSDYMx87XshvMEzQEzE0MCO1zazlmfbYR3EREkzoOJ3k7DTiq8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eP61sc8o;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD021606A31A
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 03:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD021606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eP61sc8o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796096210; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KkOY1new8V+lplX10ydAPpZ4r+kZcBj9htq9NIRfEkk=;
 b=eP61sc8oqJfYhl4GU+HUGgqVr8HuZfEPT2rb7BsOrg5B69MbAGuAXYNTvuEVe3vBOh2Nf5
 tcvS5DgsQHdyzd14+/b5bfdhTK1CNHFcn1CbrLvd64M+nlghoquYSYrPPVnbmWRe0sWAAa
 HA9UO4E8vjBQIare4pOFqz1MAdNJUkA18GUIGot2U/Hn6uzrwDZotSjM+UG91aZ+Au4udY
 PeK8fFTUNTeFdkHH5Bb6dYWcAgZh4GPX/XQ8zwAlfpCGgjiEodPC0Vrgwk1Yt1pWle2XR7
 eK2RsxrnQjlJIoRVe2U1byu2plAjvoCHH9BXp+FBdplnTQb8bb64PQ5bMHyikQ==
Message-Id: <20261201033635.193410-1-changfengnan@bytedance.com>
To: "Alasdair Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, 
	"Mikulas Patocka" <mpatocka@redhat.com>, 
	"Benjamin Marzinski" <bmarzins@redhat.com>
Cc: "Ming Lei" <ming.lei@redhat.com>, <dm-devel@lists.linux.dev>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b0e40d0+a41dd3+lists.linux.dev+changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH] dm: clear REQ_POLLED on target replacement bios
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Tue,  1 Dec 2026 03:36:35 +0000
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5

DM polls the embedded clone it passes to a target's ->map() callback.
A target such as dm-crypt can instead submit a replacement bio that
inherits REQ_POLLED. DM never polls the replacement, and a request on
a poll queue has no interrupt, so the I/O stalls until the block layer
times it out.

Clear REQ_POLLED when dm_submit_bio_remap() submits a different bio.
The embedded clone remains eligible for polling when it is submitted
directly.

Reproduced with dm-crypt on a null_blk device with poll queues: every
io_uring IOPOLL read and write failed with -ETIMEDOUT after the request
timeout. With this change they complete normally, and I/O to dm-linear
is still completed by polling.

Fixes: b99fdcdc3636 ("dm: support bio polling")
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 drivers/md/dm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 38eaae8ac9b47..be19992f10e26 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -1372,6 +1372,8 @@ void dm_submit_bio_remap(struct bio *clone, struct bio *tgt_clone)
 	/* establish bio that will get submitted */
 	if (!tgt_clone)
 		tgt_clone = clone;
+	else if (tgt_clone != clone)
+		bio_clear_polled(tgt_clone);
 
 	bio_clone_blkg_association(tgt_clone, io->orig_bio);
 

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.39.5
