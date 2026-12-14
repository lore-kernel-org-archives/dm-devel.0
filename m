Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211284;
	b=to6BtMEeLhiZ2XPsNturnAwCORVveo44eHJDgRO6kCZXLhoXQF8S1DypRA+Q82pCX1FX
	 o+XgatZXb4oyIsfzHAycxRvB88zaVe5BDbETtUuI+ahoaAIXmrAt0UXZ8/Igytn032xQO
	 xbR9Q7L7Gu36eN9k34XImJTswk8LJf0wL345kUuxTeRpgA00zaGqr/I+8f7cWeXXo6Uc7
	 NCUlHl/6lr6UCCDoVAbjb8icSrpyBGIgD4ndDfSuhjf1QQiyIcU3Z7LFDwibSUqghrT+4
	 9rQzlbi8X7ROvwjAClnahFs+xzcE0IuNsznjkei0d7nnoQh0r+rxWXXWGoW9umq9lJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211284;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Date:Message-Id:Cc:Subject:To:
	 From:Mime-Version:X-Lms-Return-Path;
	bh=S2eguIYzkKCvSip0SBdbmlsHeKG8KxsffQYbDUHit+k=;
	b=VVriYKeSLXUKvBCKMJ3hCnpshTeDSZHWT1ZnKhOAkA2Vkg/6rnII8W25xkKUltP+jSHR
	 MgMrPnzZokgyecu7H/Rh7n6UmS6Cn0zsh2BAF1m4tHiseuPlnkfZ1c5t80N13fXzztpGQ
	 OxC6sMJYbMobInBpR2NQ1B1f/k5yrB08jkrt2dOwxtnPL/aQpUA2x/N4h1oCnBqwDA5X1
	 qswGenwBoclpa5ZWdTvuSciPBKn+Ld1atHPuuORO4ybOfN4SUtvYThe0Tyn9NGiyuuoH/
	 FdLkk7gHMnXZSlKcyX44Id2LCfW48B4PcnEIqLSzDqOBJxVIOMZmtb5tRn1dRudYqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48209606A32E
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 01:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48209606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07532282|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.000385564-1.83683e-05-0.999596;FP=7589650968599873146|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=haoruiqiang@kaihong.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kN3AUaQ_1797211274;
Received: from localhost(mailfrom:haoruiqiang@kaihong.com fp:SMTPD_---.kN3AUaQ_1797211274 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 09:21:14 +0800
References: <20261130031700.2643027-1-haoruiqiang@kaihong.com>
In-Reply-To: <20261130031700.2643027-1-haoruiqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 09:21:11 +0800
Message-Id: <507d2004aaab0dc41136853d4f3d24965c610868.dfcd9f02.6539.4144.9f06.0f7665610e8d@feishu.cn>
Cc: <dm-devel@lists.linux.dev>, <stable@vger.kernel.org>
Subject: Re: [PATCH] dm-pcache: print a re-loadable "data_crc" option in the table status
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
X-Lms-Return-Path: <lba+16b1f4488+2f3849+linux.dev+haoruiqiang@kaihong.com>

humble ping...

Thanks,
Ruiqiang
> From: "Ruiqiang Hao"<haoruiqiang@kaihong.com>
> Date:=C2=A0 Mon, Nov 30, 2026, 11:17
> Subject:=C2=A0 [PATCH] dm-pcache: print a re-loadable "data_crc" option i=
n the table status
> To: "Dongsheng Yang"<dongsheng.yang@linux.dev>, "Zheng Gu"<cengku@gmail.c=
om>
> Cc: <dm-devel@lists.linux.dev>, "Ruiqiang Hao"<haoruiqiang@kaihong.com>, =
<stable@vger.kernel.org>
> dm_pcache_status(STATUSTYPE_TABLE) emits "crc %s", but pcache_parse_args(=
)
> only recognizes "data_crc". The string produced by STATUSTYPE_TABLE is wh=
at
> `dmsetup table` prints and what userspace feeds back to reload or restore=
 a
> mapping (dmsetup create/load, initramfs generators, LVM metadata). Becaus=
e
> the two spellings differ, a pcache mapping cannot be restored:
>=C2=A0
> =C2=A0 device-mapper: table: 252:0: pcache: Unrecognised cache option req=
uested
>=C2=A0
> Documentation/admin-guide/device-mapper/dm-pcache.rst documents the optio=
n
> as "data_crc true|false", and the parser and the docs agree; only the sta=
tus
> output is wrong. Print "data_crc" so the status is re-loadable.
>=C2=A0
> Reproducer, on a kernel with CONFIG_DM_PCACHE=3Dm and a DAX-capable devic=
e:
>=C2=A0
> =C2=A0 dmsetup create pc --table "0 524288 pcache /dev/pmem0 /dev/vda 4 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cache_mode writeback data_crc true"
> =C2=A0 dmsetup table pc
> =C2=A0 =C2=A0 -> 0 524288 pcache 259:0 253:0 4 cache_mode writeback crc t=
rue
> =C2=A0 dmsetup remove pc
> =C2=A0 dmsetup create pc2 --table "0 524288 pcache 259:0 253:0 4 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cache_mode writeback crc true"
> =C2=A0 =C2=A0 -> Unrecognised cache option requested
>=C2=A0
> Tested in QEMU (virtio-pmem + virtio-blk, KASAN kernel):
> =C2=A0 before: step 4 fails with -EINVAL
> =C2=A0 after: =C2=A0step 4 succeeds, mapping is active, direct I/O to the=
 mapping
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 works in both directions
>=C2=A0
> Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-ma=
pper")
> Cc: stable@vger.kernel.org
> Assisted-by: Hermes: Deepseek v4
> Signed-off-by: Ruiqiang Hao <haoruiqiang@kaihong.com>
> ---
> =C2=A0drivers/md/dm-pcache/dm_pcache.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=C2=A0
> diff --git a/drivers/md/dm-pcache/dm_pcache.c b/drivers/md/dm-pcache/dm_p=
cache.c
> index 645fc27d82ba..5d26aa6bcf0b 100644
> --- a/drivers/md/dm-pcache/dm_pcache.c
> +++ b/drivers/md/dm-pcache/dm_pcache.c
> @@ -424,7 +424,11 @@ static void dm_pcache_status(struct dm_target *ti, s=
tatus_type_t type,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 cache->key_tail.seg_off);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case STATUSTYPE_TABLE:
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DMEMIT("%s %s 4 =
cache_mode writeback crc %s",
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Must be re-lo=
adable by pcache_parse_args(), which accepts
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * "data_crc", n=
ot "crc".
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DMEMIT("%s %s 4 =
cache_mode writeback data_crc %s",
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 cache_dev->dm_dev->name,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 backing_dev->dm_dev->name,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 cache_data_crc_on(cache) ? "true" : "false");
> --=C2=A0
> 2.43.0
>=C2=A0
