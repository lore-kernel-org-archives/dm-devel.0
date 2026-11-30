Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008638;
	b=hfVyEbk921RVxqRjXgQhMSKXCGDSktYwj0g61d6G/on4KJoO3iUfU1BfmSCVPywD+aoo
	 MzQHHMisgP3H8mf2l1pD76GFjgkMHihJLRV/9ei6kcMEFEVG+3TZlivYIQ6L6zX7Of8va
	 yfcFUoN6fRveTrP2jRwQgZhe4LZya4/J7ul+fW8k8R/H5yPREOnU59QDnzsWtZZIm7Dla
	 iZjDwoyttAIyz9QjHIOK//9PBVqbvSjjIGepJUq3tIVHRRVVGRWTkZX7opvTt+Kfh4kMI
	 6KJq1NuaIVi2YDVHul84nMN4P8NLWcqbJTiZejOkn3lBKuTNsdNIApXPfZgLG0GivVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008638;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-Id:Date:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:Cc:Subject:X-Original-From:To:
	 From:Mime-Version:X-Lms-Return-Path:Feedback-Id:Received;
	bh=0Hb6wfxQ3yRfolx0xvfmdkQxI1d2VKCMVjT//KAP+Pk=;
	b=KNl2anOpbSAaNDwfndwk8dHtYAwdAIVX5MNKCoZiAGsCz5qb9VljIb70zxfAJ/7BwbGf
	 qxV2BQN+y/W1jqxZHyccRKExDz8XCDq+thcFnNqxhrguWUI7ZOMsQDo3HJd6HixsdvXsO
	 czZCmZ2uEM0mOStRGZqeLMhrsoUFfiLB4DY4776crI2gnEZYl2i6OjfRhao25ovvghrQZ
	 nQ9cSCOLtxSHZr0tHGI0vppjhzMztaODYhGfimrwmTQ3zfQE/yla94t9n25SASBIALdBY
	 tPvEvcis1aHay+qTRneMSB7fPVqmWTrVO31nQ9GMHsdVaZZQ6SmuPQTrIB6JxZTsbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.103
Received: from out28-103.mail.aliyun.com (out28-103.mail.aliyun.com [115.124.28.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08409606A325
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 03:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08409606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08790646|-1;BR=01201311R101S27rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.000151726-1.9302e-05-0.999829;FP=16813023143967348346|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=haoruiqiang@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kCubdLJ_1796008627;
Received: from localhost(mailfrom:haoruiqiang@kaihong.com fp:SMTPD_---.kCubdLJ_1796008627 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 11:17:07 +0800
Message-Id: <20261130031700.2643027-1-haoruiqiang@kaihong.com>
Date: Mon, 30 Nov 2026 11:17:00 +0800
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: <dm-devel@lists.linux.dev>, "Ruiqiang Hao" <haoruiqiang@kaihong.com>, 
	<stable@vger.kernel.org>
Subject: [PATCH] dm-pcache: print a re-loadable "data_crc" option in the table status
X-Original-From: Ruiqiang Hao <haoruiqiang@kaihong.com>
To: "Dongsheng Yang" <dongsheng.yang@linux.dev>, 
	"Zheng Gu" <cengku@gmail.com>
From: "Ruiqiang Hao" <haoruiqiang@kaihong.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0ceab1+3ededa+gmail.com+haoruiqiang@kaihong.com>
Feedback-Id: kaihong.com:2:all:larkmailservice
Received: from ubuntu24-dev.. ([219.142.21.190]) by smtp.feishu.cn with ESMTPS; Mon, 30 Nov 2026 11:17:04 +0800

dm_pcache_status(STATUSTYPE_TABLE) emits "crc %s", but pcache_parse_args()
only recognizes "data_crc". The string produced by STATUSTYPE_TABLE is what
`dmsetup table` prints and what userspace feeds back to reload or restore a
mapping (dmsetup create/load, initramfs generators, LVM metadata). Because
the two spellings differ, a pcache mapping cannot be restored:

  device-mapper: table: 252:0: pcache: Unrecognised cache option requested

Documentation/admin-guide/device-mapper/dm-pcache.rst documents the option
as "data_crc true|false", and the parser and the docs agree; only the status
output is wrong. Print "data_crc" so the status is re-loadable.

Reproducer, on a kernel with CONFIG_DM_PCACHE=m and a DAX-capable device:

  dmsetup create pc --table "0 524288 pcache /dev/pmem0 /dev/vda 4 \
                             cache_mode writeback data_crc true"
  dmsetup table pc
    -> 0 524288 pcache 259:0 253:0 4 cache_mode writeback crc true
  dmsetup remove pc
  dmsetup create pc2 --table "0 524288 pcache 259:0 253:0 4 \
                             cache_mode writeback crc true"
    -> Unrecognised cache option requested

Tested in QEMU (virtio-pmem + virtio-blk, KASAN kernel):
  before: step 4 fails with -EINVAL
  after:  step 4 succeeds, mapping is active, direct I/O to the mapping
          works in both directions

Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-mapper")
Cc: stable@vger.kernel.org
Assisted-by: Hermes: Deepseek v4
Signed-off-by: Ruiqiang Hao <haoruiqiang@kaihong.com>
---
 drivers/md/dm-pcache/dm_pcache.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-pcache/dm_pcache.c b/drivers/md/dm-pcache/dm_pcache.c
index 645fc27d82ba..5d26aa6bcf0b 100644
--- a/drivers/md/dm-pcache/dm_pcache.c
+++ b/drivers/md/dm-pcache/dm_pcache.c
@@ -424,7 +424,11 @@ static void dm_pcache_status(struct dm_target *ti, status_type_t type,
 		       cache->key_tail.seg_off);
 		break;
 	case STATUSTYPE_TABLE:
-		DMEMIT("%s %s 4 cache_mode writeback crc %s",
+		/*
+		 * Must be re-loadable by pcache_parse_args(), which accepts
+		 * "data_crc", not "crc".
+		 */
+		DMEMIT("%s %s 4 cache_mode writeback data_crc %s",
 		       cache_dev->dm_dev->name,
 		       backing_dev->dm_dev->name,
 		       cache_data_crc_on(cache) ? "true" : "false");
-- 
2.43.0
