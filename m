Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700196;
	b=tfcBKV9/YQqrhBKocdVbUGwfOOVPw/CLIrrZFd2htqqunHgN58TrJGzy5MPCI5UKGI6d
	 p3dTNAQwVSr7whtO5/LRBjrsV2n9LfeBT71SySSyNbhZbWhH5IkECh7uB2kZ2JY6yabhw
	 7M9KN9rjX0TkhMWoe4m/Uxyhn3lRLv+Bp8ygJ/5DhCKUrS/gwHgi/68dXNIytLnQ3svEK
	 roZG/hfi14PX5DztW53So/wdP7hFmi/mmYZ8kDCkqpqwbmrH9Sk84/BGa3PIYnDcu2Ec+
	 NNZAfX/nfUcmYbbcY9nWZzcBu+njvrJtwPbKgHf8qDYRNih6yD9Pf0mJ42X33XXFjPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700196;
	h=DMARC-Filter:DKIM-Signature:To:Date:X-Original-From:References:
	 X-Lms-Return-Path:Reply-To:From:Message-Id:Received:Content-Type:Cc:
	 Content-Transfer-Encoding:In-Reply-To:Subject:Mime-Version:
	 User-Agent;
	bh=tQ1FeaT2oKZ3bAI5X+hykqr40yyfs1R8AUBqL2bPa2w=;
	b=0cZnxACkxIXg8thKbkyp35w1D/Uk3CK76hkmNITgyZZgWSbEe+DCwDy+gLh+Q69ks3yW
	 tk837NjOA0qiLxptBrmnlCQJQmD5Y2TMnaag/V9D2ed1AraelUnE6ZBiF1bEA7IGAhZua
	 HCDozXBVMKC5dtzU/a8dbw8h/JErL4pyZeglGx5I2WHEdbklk7IY2Tc8nKK8RJZgo2Rp3
	 HMLyKwuwHDU4iwuEg7eqtzm76oV5JEIXslMpEE7hVQeXg7+93JYzC4FavWoPfxDS6qgWB
	 suu1+ze3IlOq93H/jD19gP193tGoCifNfoSNWxsjaSMT6OKrFneEP78f5n4ibcnT2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=an7aQcLn;
	arc=none smtp.remote-ip=209.127.231.18
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545AA606A32D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 03:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=an7aQcLn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796700185;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=tQ1FeaT2oKZ3bAI5X+hykqr40yyfs1R8AUBqL2bPa2w=;
 b=an7aQcLnmqLmA1n4i8TocO/64kvkl3A4nqKrq3z/ZBQYg6CLEnAtaf45xqB0xHA20CifLb
 TwI1Alg24uIJlLj67SOnJM9qteO8urXHHEG0xOuOPAT4K+XdaF8KI8NS5AzncRHiLBYCQ1
 j44YUMv50iAo4fNE6/NCJjlNOJTlfZXQ3+s8yzHDXRqhZnvnnjqAnMeihwbyGqX8OmOmqN
 ll2mUC1CzODoq0tQKPZ4qLlm13MZ8jJG/0XM/NmGe/gv5WIIuxbqSE82R7YR0s50w20jSP
 sxeyEFMsSAygt0RlRFEkNKDPZgL+Bw6bd8wOveC0NBscVn+KbMuwhBxpqVwbRA==
To: "Yingjie Wang" <x-professor@outlook.com>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Tue, 8 Dec 2026 11:22:59 +0800
X-Original-From: yu kuai <yukuai@fygo.io>
References: <20261207073357.3260613-1-x-professor@outlook.com>
X-Lms-Return-Path: <lba+26b177818+6640d6+lists.linux.dev+yukuai@fygo.io>
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>
Message-Id: <a64b3417-f6dc-4570-973e-329b3ba58224@fygo.io>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 03:23:03 +0000
Content-Type: text/plain; charset=UTF-8
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Mikulas Patocka" <mpatocka@redhat.com>, 
	"linux-raid@vger.kernel.org" <linux-raid@vger.kernel.org>, 
	"dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261207073357.3260613-1-x-professor@outlook.com>
Subject: Re: [PATCH] md: check major_version before indexing super_types[] in analyze_sbs()
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird

=E5=9C=A8 2026/12/7 15:33, Yingjie Wang =E5=86=99=E9=81=93:

> analyze_sbs() indexes super_types[] with mddev->major_version without
> checking it.  The metadata_version sysfs attribute and SET_ARRAY_INFO
> only accept versions that have an entry, but dm-raid sets major_version
> to 2 for its own metadata.  dm-raid normally never gets here, because
> md_run() only calls analyze_sbs() when mddev->raid_disks is 0.
>
> A crafted dm-raid superblock with num_devices =3D=3D 0 does get here.
> analyze_sbs() then reads past the end of the two entries of
> super_types[] and calls through whatever follows them.  With KASAN and
> UBSAN, this shows up as an out-of-bounds read of super_types[2],
> followed by a call to address 0.
>
> dm-raid is fixed separately to reject such superblocks ("dm raid:
> validate superblock num_devices and raid10 group size").  Also make
> analyze_sbs() fail for a major_version it does not know, as
> sync_super() already does with a BUG_ON().
>
> Signed-off-by: Yingjie Wang<x-professor@outlook.com>
> ---
>   drivers/md/md.c | 7 +++++++
>   1 file changed, 7 insertions(+)
Applied

--=20
Thanks,
Kuai
