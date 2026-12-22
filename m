Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950881;
	b=RjHAxEFhaHsiV3qHEcxZpMqLUrqj5PR4WQ4oV57jxplq1NbPOWm+ylyQiy9Lqs8TrLoZ
	 fuiZceCAsIG14ywqjOl/aFPNrjmX301Knzad+YXcg0uyhrbGYYkLdfFnO53LmCaMoeHBP
	 Y0pLw+sD49HFnjKnLu4O4NLDG1NHnvG72izVS4bH6Vk4/GGX4qiTuHHqx0OA39HS8Dic1
	 v4G8NFjSQ8Ki4b/7iocZtKVzUtpBaLneAkbgMxmn2iIdEbVM2BcLTwmXZcdbGa+1EyEqt
	 QEKedhTMl4avVn/l/h+U7HsOz58tpxZNuC/Npz7LjRcRo8Xltxz+99kT5h7O/781wQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=B+Ps2/X/6Ca2DCtVKRLVykksxj5zCYHM4pDtjNhmOxo=;
	b=Ijsrdlaz/d7k9CmNt2drC4JNtyn+x7hH0V8r7lvxMKjHhga0r0d6Nh6Bnbq/RZAJWq79
	 RaTlbZF6dc4/AzWZOCqcd4erlkLUK/KSMZmqFOg1+xDtVqVeLFgZov1TF8XZsqbadWAkx
	 /j/T5dkv16Xi2lL5vSFrJtrxFzeBXNXMPRp+MiTR2OzwF0bDtTOGvHHw0oTAVSyVgoi1j
	 aIryb22tbQef13ntCjCCa++kynAc5Kg/YI31V6ljq/f72WGWXc5M2vcC9ygKI+/X4nSAc
	 TuFGUm0RR80YD3DZEcyoLqLHsP+us/B0vWpoo0U/3e3xCnrWcG9VxJRxwTD6BkXnzRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jcjbYoX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2102606A31A
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2102606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jcjbYoX
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b90dbff7e5so2243437b3.0
        for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 06:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950880; cv=none;
        d=google.com; s=arc-20260327;
        b=KjAxnVCLYI7zwWId5nWXgwYRPFsvF2DeZJsQQu4+bPWCdXo2OFBXjsChuoW3qJSet6
         D27H1Utec8bcXDoVnkCgeqwofECr4b9xp1xmDGKMMBVyJxzvpKw9QQ4rMCxaxJmngWGx
         v9c228xzFs/WlbigY/0vL7nQnC25fQPwwMJhr5TgMhLsnA2GINaUjs5weo5Onu7boqGj
         p09luwdv5eovC7IPTaxlsncC/A50gfM4o7UcifRRE2ghQx6szTCH268g4MBXVGjb+chi
         dLGVXeEHGFV4tjbukQwt0M54BXZRavB2NJ4tnTNS77LvcOUm1toXubZuJYBKh8zsqtRP
         C6Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=B+Ps2/X/6Ca2DCtVKRLVykksxj5zCYHM4pDtjNhmOxo=;
        fh=IxFlxuxH/3Tp1YjwLe2WKCGYHzYQKiHvOsw/VOnMkIQ=;
        b=pbs1GYwvV3HSrp7rC8aRrNAKtYRme0iwXlqokozVVvzUieXa4HbVCqrQWpXMS/2qSi
         hp3LPijL7+kjHRjlOl79j80naZ2fMN+bNkT2TWM27jIuz2Qc4aYgGV0fUn2bnaMWDHfi
         gqqODjz3eRH8hkpcx/8DE8Xwc5ZAmvVaS5ZZCyCHilS6j7KGXCKqfLB3nsq1kiP3kfFb
         2huWuBR8tFyaRYudUHoMIV+SNKkCu2pyDizUBi1aeDZrD6oQVONrfVgVfuHEmD2Ef/sG
         E4oOyC1xS5HysxXc8Q1+ajTnzlhWOh/1qI16kh65fy8czLyKWNBwylT1pl8K7OfDAHXP
         V+Sw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950880; x=1798555680; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+Ps2/X/6Ca2DCtVKRLVykksxj5zCYHM4pDtjNhmOxo=;
        b=0jcjbYoXKZBJoODtHTU5rmz/vo+fKsMVjzpMeLiqa6j0BDOjDiQ81Ue3RkVLlmv2DV
         AfEq3sD8tFxcBxEO2QOxOaGuOxqYvJ+IjFgwX7pBJMKFqC31niWZjI2XUpJf/gLLcEmR
         6oZ/G5mUmt/+lBz6vjVvRg/IK20vmVathdH6DuFQ2ZadRsMWYsGJxm8ByIqmnJblW3xU
         +VRqhKDq4mL3KBfXLYPk8HSi/UQsJwzFAU1iFF6f5hqyrqbyykJXmZUEW22zDQw5G5DH
         MircO+ed+9GVy2e6HFS2Buz9Y9oJq3g33F14EAhky8ADB6W66Fexr3Krvpo75fFXFAWU
         RzaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950880; x=1798555680;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+Ps2/X/6Ca2DCtVKRLVykksxj5zCYHM4pDtjNhmOxo=;
        b=20O5FivNlQ3BHa5YnPXpYazH1v530r65pto/eUVZSRBJH8STnVnGt7S33H5fprPyas
         172ZhjbhpaD4TEspKX5qHyHrQkUpZjdsDf4mTgrm0oESPu9GZfx7+DOUfLBFtTm57edL
         4wskZs4hBGks07qo0hYiGNeDJL0Gu71S+QUPpAXMv5Ae6SZZU92CWoi0j+Wc/nK3aFJ4
         9CKSb/R0EVcX1vQ8LKrJfRahGni40CkMkvY2pitMy9XwxKYkaohAs+099n5mT964lsIh
         p6/D/7eGceoWrdj2phXfqdNBNyag8qY0NkPoTTartjnYu69ehk9z9hG7fHuz5RpWeOFM
         Jh6g==
X-Gm-Message-State: AB4q+uFtsNwvRmZsUA1inLtDVK49hPrY+Oor65mc9BkSVtMNEkJhCX7z
	omwuGs2sDnokUfNQ0f2lVRI9eOts75Un9mynNiwErX3rawzJkb3KaOgaapG/kv4ChHhJIU37eI1
	sxe/HYn9eEsQG01/bihzzSyko3aX0zqA=
X-Gm-Gg: AZFdTZfHPgDImGFqVb+W2CvzcqWpHHdyc8F4vms+y8G/S8EWhZtG1UQm7irKF0ju2C6
	oiJOXivlkrCmxFOZCtAWe1pFQdsk1kduWZM/zyuh6R1fWfLip7Qt4x5ExRbmb5twlORx03J4F/Y
	brdRy2LAT+tI++/U9qzQlKwjPZv4XY6F8a6j3ojFd12tIOCIMjqpmgyswy2B45AwdHUNLU8rKAH
	i9qNQkKFUUH/X9o/HbKEVVj3LG4z7GfWv1T5ZjMgSUJ7jN2hl85+z+f827u8lcHlze82Y50cN/E
	6O1I6afYQkR0KDdTmbG5DG4/0/jFpnJf4SlVqDzEJvysK5y4mk9Z4e7AbdpNR8+jYJt0g5tbLDn
	mGr1WrzKX6IPCgG9GKoOlrLFsUarSBkYTYYlhMn3J8czBwwkc+BurXXxpUg==
X-Received: by 2002:a05:690c:c107:b0:8b7:f358:701a with SMTP id
 00721157ae682-8b919300836mr5791707b3.62.1797950879775; Tue, 22 Dec 2026
 06:47:59 -0800 (PST)
Received: from 501727144966 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 06:47:59 -0800
From: Zhucheng Zhong <249707737z@gmail.com>
In-Reply-To: <aypMiWMWAEACeNXE@hovoldconsulting.com>
References: <CAFme0OQa+t4z6GwaKbtg1x+xT3uFY20RH567K_axTS83px3Ygg@mail.gmail.com>
 <2026122125-playlist-hacksaw-dc09@gregkh> <CAFme0OQhEYfFfgpKp0vWqSe=x=VkNu1=a27i48+k_T=Snxw=yA@mail.gmail.com>
 <2026122259-fable-autopilot-84a4@gregkh> <aypHoj6oaTQ4Va56@hovoldconsulting.com>
 <aypMiWMWAEACeNXE@hovoldconsulting.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:47:59 -0800
X-Gm-Features: Aa3M54pAoaMQxZUMdj4B23xizzj23N88ZR_14YnRM2QEJULWscHKDexYe1J-Afo
Message-ID: <CAFme0OTKghZpECAZFfXv0RFYU8xSZdj96XStyTvHEQVaeba3Hg@mail.gmail.com>
Subject: Re: dm-mpath: slab-out-of-bounds write in multipath_init_per_bio_data()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dm-devel@lists.linux.dev, Alasdair Kergon <agk@redhat.com>, 
	Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, 
	Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Greg, Johan,

> Unless this all depends on CAP_SYS_ADMIN, as is in that case it was
> never a security issue.

Yes it does.  The only way in is the device-mapper ioctl interface, and
dm-ioctl.c rejects that without CAP_SYS_ADMIN (capable(CAP_SYS_ADMIN) at
drivers/md/dm-ioctl.c:2179 in v7.4).  Agreed it is not a security issue.
Dropping security@kernel.org from the thread.

> That's a very old kernel, always work on the latest release from kernel.org.

Re-done on the latest release, v7.4 (kernel.org, 2026-12-20), built with
KASAN: the unpatched v7.4 gives

  BUG: KASAN: slab-out-of-bounds in multipath_map_bio+0x43f/0x450
  Write of size 8 at addr ffff88800c86aec8 by task poc_mpath/376
  which belongs to the cache bio-264 of size 264
  The buggy address is located 64 bytes to the right of
   allocated 264-byte region

With the patch below applied (same config, same reproducer): no KASAN.
v7.4's drivers/md/dm-mpath.c is byte-identical to mainline, and the
reproducer is the same one that hit 6.12.121 6/6 (patched 3/3 clean).

> Full/real name here and in your signed-off-by line please.

Sorry - Zhucheng Zhong <249707737z@gmail.com>.  Fixed in the From and
Signed-off-by of the patch below, and re-attached against v7.4.

Thanks,
Zhucheng Zhong

From: Zhucheng Zhong <249707737z@gmail.com>
Date: Tue, 22 Dec 2026 14:50:00 +0000
Subject: [PATCH v2] dm mpath: always set per_io_data_size to the full
per-bio-data size

multipath_init_per_bio_data() unconditionally uses the full per-bio-data
size:

	return dm_per_bio_data(bio, multipath_per_bio_data_size());

i.e. sizeof(struct dm_mpath_io) + sizeof(struct dm_bio_details)
(24 + 64 = 88 bytes), and then calls dm_bio_record() on the
struct dm_bio_details that follows struct dm_mpath_io.

multipath_ctr() however only sets ti->per_io_data_size to that value
when m->queue_mode == DM_TYPE_BIO_BASED; otherwise it sets
ti->per_io_data_size = sizeof(struct dm_mpath_io) (24).

The two can disagree because dm_table_determine_type() inherits the live
table's type when the new table has no data devices, and multipath is a
hybrid target (it provides both .map and .clone_and_map_rq). A multipath
table with zero priority groups loaded on a device whose live table is
bio-based gets t->type = DM_TYPE_BIO_BASED from the inheritance while
m->queue_mode is still DM_TYPE_REQUEST_BASED. per_io_data_size stays 24,
but multipath_init_per_bio_data() writes 88 bytes into the bio's
per-bio-data (bioset bio-264) -> 64-byte slab-out-of-bounds write:

  BUG: KASAN: slab-out-of-bounds in multipath_map_bio+0x43f/0x450
  Write of size 8 ...
  The buggy address is located 64 bytes to the right of
   allocated 264-byte region

Fix this by always setting ti->per_io_data_size to
multipath_per_bio_data_size().

Reproduced on v7.4 (KASAN+KCOV build, same config) and on 6.12.121;
with the patch applied the same reproducer no longer triggers KASAN.
The reproducer only reaches the path via the device-mapper ioctl
interface, so it requires CAP_SYS_ADMIN.

Fixes: e83068a5faaf ("dm mpath: add optional \"queue_mode\" feature")
Reported-by: Zhucheng Zhong <249707737z@gmail.com>
Signed-off-by: Zhucheng Zhong <249707737z@gmail.com>
---
 drivers/md/dm-mpath.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
index d2e94b96d2e4..ad8d3bc4e79d 100644
--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -1266,10 +1266,11 @@ static int multipath_ctr(struct dm_target *ti,
unsigned int argc, char **argv)
 	ti->num_flush_bios = 1;
 	ti->num_discard_bios = 1;
 	ti->num_write_zeroes_bios = 1;
-	if (m->queue_mode == DM_TYPE_BIO_BASED)
-		ti->per_io_data_size = multipath_per_bio_data_size();
-	else
-		ti->per_io_data_size = sizeof(struct dm_mpath_io);
+	/*
+	 * multipath_init_per_bio_data() always uses
+	 * multipath_per_bio_data_size() bytes, independent of the queue mode.
+	 */
+	ti->per_io_data_size = multipath_per_bio_data_size();

 	return 0;

-- 
2.43.0

(Reproducer: root, needs CAP_SYS_ADMIN; DM_DEV_CREATE, load an empty
"zero" table and resume -> live type BIO_BASED; load a "multipath"
table with args "0 0 0 0" (0 priority groups) and resume -> the table
type is inherited as BIO_BASED while m->queue_mode stays
DM_TYPE_REQUEST_BASED; then pwrite() to the dm device triggers the
64-byte OOB write in multipath_init_per_bio_data().
