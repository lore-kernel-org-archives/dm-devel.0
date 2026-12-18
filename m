Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626707;
	b=274a2zDGbnHk/3cGIR5LMeVNyBkTAp3s/uvCkAiBJm6bOCkU5dsa1JQ+8XElAxcu79Hh
	 HT4RJXD6U4324Ojpy8OkyE8jvoW5j4GqdZZzulJ9J3+AtLM2L3RFycZzcHcp69jocNSIW
	 qKnQ6Y6WDL9YakiPjVcsGvMEHcDBGKyAj9Eq9jhshQEuGRRmi+CE6cv2WUGwzZ3q3wPoK
	 Mcj8/arGVb9srtAoP9hSvtxw13fF/LZb6jPtwHNgUuWVPGkNKmw7tZYqOvFYY1r8LuwfC
	 gitGMJGoAkmucdSHk7ghz7F5yJ/YPvayWdk3VLFYS81QZEG3JLpxZdRdTySX9V6WPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626707;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hLs9ndUeEFcC1FhzEP1oqZVYXx3qSYaIx1fKkhMj16w=;
	b=nCbMnNHEc6KVD2OHspOTsoi1NstBQoKKWKSgjSGsO4bgZBxt48YG/QqaZ6R3URpiD0fX
	 0TeqNX/ui9DCINY1XdXzG3brhgcCreHM6nqmx3NZqial1L2XlhKAm7ZV9yzw/AVuBj6tk
	 XzneN+7+iHnr4VS2ZeVOAxBuvvraAtuMlBRsbEUXTchdzWDBGXbmVDUwBj0mS2N4TWSJi
	 mIOGkkzGrWZbZw28+AtZ0DfUkjSbVuSVxIOjpKSJDXyFIopBkXDFR7eKQ6cKDXgFqykwa
	 70XEW9j62c4vPDMN3yA6OoSHVXq/On0LH6qNWDUbSvAdAVXPSlnhOkIjOsys4xWnPOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="jdCB/Pki";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RVrmF13q;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8539B60A262C
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 20:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8539B60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=jdCB/Pki;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RVrmF13q
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id C93BF13808D0
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:45:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 15:45:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797626705;
	 x=1797630305; bh=hLs9ndUeEFcC1FhzEP1oqZVYXx3qSYaIx1fKkhMj16w=; b=
	jdCB/PkiS7besuFAC9/lDCr/TBH03zwwCSbEqmgtMTYTn8nySliS868A6+632H/2
	fpcjjVukLnlfSRJ+zLaSEH813c2zj2c+4gbuy/ygJ11j81A8oVMUhFIoDRA0L4e1
	H1y2CbQMpSsbtxjJOoic6+1DCPv2lOdUYHX00RwTvbY2DKQuFeNVGgw6QlvHiw7e
	+KGWGs1MUQCiFgnWfAx3LJy2j7WvCUoU5c04xte+d68KivSX+0t2YV7+7jldKT32
	A3nW1CHVuM/yUUrCTwrP/ia4Bm/ziJTdPLKpgBL8DCbGTKb8VEY6pCrTfyLSFPra
	bl5vqP7yUkWKhsSDHYNeeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797626705; x=
	1797630305; bh=hLs9ndUeEFcC1FhzEP1oqZVYXx3qSYaIx1fKkhMj16w=; b=R
	VrmF13qeyUeE5Ile6CjyC477H8xvl+xck6LlkntUR9fcdgod4ssubqiuorN8ZQPF
	MiEHMcJImSJL1jV9iyei8r9Bvl/PaUOXnSb0ck3f5ixOPkG6bkHnVaKRzMLUBNIq
	fZYFyw2X+2FjKYMSpZZ6pvdYAQnPwA/KY8nvJyI/bgfj73hNPKG1UYA1dwZ1gsO+
	LhKxf11OHv9SzdP02gIHO0Y1WlDXGMYsWYyAHl43MZyNkauI4Exa/E1z88hPWXnl
	EO9/IBqYntm7l+xcprpSa3QLecVFQy2IyJ0k9jST1cANYPfCrGQSqOGZXzeh1rCx
	TsxTl51jxXMQZm8v+I4Sw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797626705; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGRtLWRldmVsQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:iUEQJvtleybdIruOPbKJXBHfXWGezpnMUGNsDd7M+kaE0GN
	alG3CY+6sBWR+kNcgPZ7iNpjWT2It2AvbY6DslV5JEvzEEmWuh17dNfulsJdRMIl
	g1F1YG2qmTb2QL+1FRbyRozLO/PcNMvKvN9mSQm0aWCYmqpqvrzwXRB/a2Qc39Vs
	MdyTUPHOkJI+qOlod231Km5Uns1mXoJzCZLrKD9JEr5TDWXfRLgXEgC7SztNZv6x
	FVDDVwuLciX7M0bmRczljN5tNkYsJb7AJoXaLlxFtx6PE+lSdLi7zvcohp2cRDzm
	o50Kr/95xQBz50qyyg6iFsOYLJFS6x55HQSGlkA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7FLKF4cYOsrpEaP5tsS/NO4wb5TxcxOYifEJgE2Ri7o=:2EuKlZC4atU7rGESsBr172L2y025yvdAKknVpdc2tmE=;
X-ME-Sender: <xms:UZslaycoMGKgto0Pv7JP96ke-qe82YjgVOzQ_co0fM9tGoMCRUxNaQ>
    <xme:UZsla8rYKfqFGCDPgQv7egNW7_FtvgPH6Lz1iT5SgnPkxYUtJ9w-JscpIl2rgjLx7
    noLXWEvRBKitZce3B1bvjDbZVEvRPnh3E6peLPU-wy9_5LovcpO-PQ>
X-ME-Received: <xmr:UZsla0PG1euxRFLPlCLpDapl1QM9iEBr-PetUWb6XIRZ_2SBTsywm9LR1RGDpdIvMYlB_Bwr>
X-ME-Proxy-Cause: dmFkZTE+5k92YQqRp0PqWaF2O1wacetDxw5llN025Yj8ynhvgrJXoXHBh4LQ0Ovr2rpo3a
    VmRttBfcZAvIfxdaxlQ7zhQGSaJRYwzu0XDzSKYC/1Xul+z7pposa4F+F6M/rGzfPNhnGS
    3y/Qla1u6ElAURHyxUKGeItEqr9VISohFBmdZpIk0uN6tytcffJDCD4oP8KgNEIdC/Bg5/
    7RzhzAg71BjjvkV3JXUrUHcVxvnaeSaudPi7kM2eAg3T0wBxpCFB1b2q8Hr0uwFLNy8mkr
    FDgV6FkQfNo+wZOdS/OdWJAtm+bK7DOpDuGB30cjjnODEGbwaHMpn5vcVm5pUkAO0PylEZ
    ZO2mq+p0tgbE4XSHj7b2lTlzlW8SOgIewsMhdiWuPCe8FbBuz+2KU4HOUWnCaS1hkY0Cv3
    znABKbFxXdAA3ixZnZTTIOhPrl+FVdw9IWzl9n8LFFoxx1NzbFZt0KctuKeOyLM5CXBQqA
    PLK63SIerLbXdRj+B9iLPWrT3cuFuy6G9zSKnUVqmI9fHxBzP3soYGxpIDgRqkUw+zjdUM
    to/TnvjIzQ63CekWIRDLNmDD1WMeccwHjUFphLR+qrD3xa6j4Z9G32HALGBJ9frKo+Q+3c
    dURbJf0k5o6h8BxK3E6eNr5rOVEYo9Si+d1cEwJ+ogGdpqK2zuBSCs3aNVyw
X-ME-Proxy: <xmx:UZsla3iDtdFbIE9l07zkcDxZbAVQ9aO2elVP-Jn5Z8S8zqLxXmDeIw>
    <xmx:UZsla_sCrRS8TdUIuBok5EzYhr4qZoWyfoiucrdgieA4osdL5cgwiA>
    <xmx:UZslazjIMNgnT8NcimvVFC0FwLZpIblpcx5U3a7D3-wLfImCXzZhYQ>
    <xmx:UZsla9ZnZWCyLBLLUFaRJSil3k_9H9KYogYEUOg1z8BVtNaDYTKr_A>
    <xmx:UZsla3fZULNlKniS0MUCWHYPlQtdB4amewxnzd-ve1y-QZYja3VRW_dH>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 15:45:04 -0500 (EST)
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] block: don't report FUA if a stacked disk doesn't support it
Date: Fri, 18 Dec 2026 15:45:00 -0500
Message-ID: <20261218-b4-block-fua-v1-3-32ee5a629b93@bacik.io>
In-Reply-To: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
References: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

A stacked device says that it supports FUA if any of its disks does, and
some dm targets always say so.  If one of the disks has a volatile write
cache but doesn't support FUA, the block layer flushes that cache after
every FUA write, and the file system doesn't know.  If such a flush fails
the disk may have dropped everything in its cache, but only that one write
gets the error.  The next flush from the file system succeeds, because
there's nothing left to write, and it has lost data without noticing.

Clear BLK_FEAT_FUA in blk_stack_limits() if any disk has a volatile cache
but no FUA, and don't set it again in dm.  Whoever looks at bdev_fua() then
sends the flush itself, like on the disk without dm.  REQ_FUA still works
for everybody else, because bio based drivers get it anyway, and blk-mq
adds a flush.

An O_DSYNC direct write on such a device now flushes all of its disks, and
not only the ones that it wrote to.  md, dm-raid and bcache still always
report FUA.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 block/blk-settings.c  | 14 ++++++++++++++
 drivers/md/dm-table.c |  4 +++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269f..be12d49179c7d 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -764,6 +764,12 @@ static void blk_stack_atomic_writes_limits(struct queue_limits *t,
 	t->atomic_write_hw_boundary = 0;
 }
 
+static bool blk_emulates_fua(const struct queue_limits *lim)
+{
+	return (lim->features & BLK_FEAT_WRITE_CACHE) &&
+		!(lim->features & BLK_FEAT_FUA);
+}
+
 /**
  * blk_stack_limits - adjust queue_limits for stacked devices
  * @t:	the stacking driver limits (top device)
@@ -788,11 +794,19 @@ static void blk_stack_atomic_writes_limits(struct queue_limits *t,
 int blk_stack_limits(struct queue_limits *t, struct queue_limits *b,
 		     sector_t start)
 {
+	bool emulated_fua = blk_emulates_fua(t) || blk_emulates_fua(b);
 	unsigned int top, bottom, alignment;
 	int ret = 0;
 
 	t->features |= (b->features & BLK_FEAT_INHERIT_MASK);
 
+	/*
+	 * Don't claim FUA support if any device needs a cache flush to emulate
+	 * it.  Devices without a volatile write cache don't matter for this.
+	 */
+	if (emulated_fua)
+		t->features &= ~BLK_FEAT_FUA;
+
 	/*
 	 * Some feaures need to be supported both by the stacking driver and all
 	 * underlying devices.  The stacking driver sets these flags before
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b7fa6..8bd8e27164e85 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -2071,7 +2071,9 @@ int dm_table_set_restrictions(struct dm_table *t, struct request_queue *q,
 	if (!dm_table_supports_secure_erase(t))
 		limits->max_secure_erase_sectors = 0;
 
-	if (dm_table_supports_flush(t))
+	/* If the underlying devices have a cache, they decide about FUA. */
+	if (dm_table_supports_flush(t) &&
+	    !(limits->features & BLK_FEAT_WRITE_CACHE))
 		limits->features |= BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA;
 
 	if (dm_table_supports_dax(t, device_not_dax_capable))
