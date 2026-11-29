Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937821;
	b=o1SDKe7ALuZi0mHhSMy9xYVzxnQCsOQaSGJ1ueqIjQ3QA59vdy9n4uj/qWbJwqFkOMgL
	 84loMzdmCO420IGN2imX6lls4M4Bl6SQ+H9R9GQy5qqLfmsjzVRwGv/zWQl43+50KWfXq
	 vuijJQhT2BRbsHMB+0hkio+OlQla4p7bl2GEsPZ8l+ki5/8VI09knmUHJtmq4lw+TEztb
	 4azpr5p7KEnK2Rtsgg1awX8HsJkbR8eJyrsp+bbnNQ6KudZo01opgeWcX/oo4EW24Ylo+
	 SLZV6j/4OaAYtXz2mpOJosmg0euC4tjyIcTQ7zWsc5KIRMwQFaM8IDqZc0g96L73/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937821;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:In-Reply-To:Received:
	 Message-Id:X-Original-From:X-Lms-Return-Path:Reply-To:Date:
	 Content-Type:User-Agent:Content-Transfer-Encoding:To:From:
	 Mime-Version:References;
	bh=a1dLIjLNNbrD97va3FbO4TATuCiNDR2HfyZmG907lWo=;
	b=oAyWdoEkVoX40TkLPuUJvUQR1RxOWMvCPg0z0/VCi9s1ItUYkCm1dKrrDiNlKAOZB02P
	 UQk4gTswGSvFiB4c7H49jFHdr539EcLOxhpUgTE2pycz7zc857T796mTvbf8dwJFoefJe
	 U93Rb/7IwgYNf8I2LWvjIUTaZ0PMIEVqcMTmoUgKf8nDiQqmRlx62/WZ58kBznWturRFr
	 FaLawEuQm3xXogzLPMTzNWLgNXNVNeNYEiOVyf9CFIYbn0z0mTw5LzHd1VwZHt0lnzAYT
	 TOIupUM5tgxB7Awgctg8KMV1K0ISwxTYJX2dgO4FEmWa6YBQe+dPSwGurGzml68LuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gEVkMGVr;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4691606A31C
	for <dm-devel@lists.linux.dev>; Sun, 29 Nov 2026 07:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4691606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gEVkMGVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795937814;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=a1dLIjLNNbrD97va3FbO4TATuCiNDR2HfyZmG907lWo=;
 b=gEVkMGVrd55r0NrzOztwvF6Dl3ryu3+ZXmHlRTUWfmD1sDd29zdgGbMPugGE8w7OHpuxA8
 Y0LAxkKXzW8t8mQrymWmj3pazSFXj2DR+/rSnBQibd8aCG1liSNsbxOONAqEWki0PufCF/
 D4N4Usc7b9d6fVcKWGefaXL4qkDj64Ej5mNZtJ4E/LvNqyCKvY3CTdXaRnWa/UhoVD718m
 02LT4iAJG3cxpT6fSsFtwnrQltL5ahPN2IRtmD+lbt+i5WTsMu9ZFoBdKzlRpl7pkf8R4L
 FXYaxCTcO+hf+T6fsGQG80/W6zwFD7RK0glgp3tTDhkGgTrmz1qBloonjYy/lg==
Cc: <dm-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<magiclinan@didiglobal.com>, <xiao@kernel.org>, <neil@brown.name>, 
	<agk@redhat.com>, <snitzer@kernel.org>, <mpatocka@redhat.com>, 
	<bmarzins@redhat.com>, 
	<syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com>
Subject: Re: [PATCH v2 2/2] md/raid10: Preserve recovery flags on reshape abort
In-Reply-To: <20261120111757.4705-3-nenkov2004@gmail.com>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 07:36:53 +0000
Message-Id: <d490c53f-01f2-44e3-af60-066b076a9028@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b0bd616+b556e9+lists.linux.dev+yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Date: Sun, 29 Nov 2026 15:36:49 +0800
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
To: <nenkov2004@gmail.com>, <linux-raid@vger.kernel.org>, <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com> <20261120111757.4705-3-nenkov2004@gmail.com>

=E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:

> raid10_start_reshape() can fail before it updates the recovery flags.
> Its abort path clears the entire recovery word, including the
> MD_RECOVERY_FROZEN bit that dm-raid requires until raid_resume().
>
> Keep the recovery word intact when rolling back reshape setup. The
> preceding dm-raid change clears MD_RECOVERY_WAIT on failure in the
> caller that set it.
>
> Fixes: bb63a7019df9 ("md/raid10: resize bitmap when required during resha=
pe.")
> Reported-by:syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com
> Closes:https://syzkaller.appspot.com/bug?extid=3D8b22a0459202f76b4096
> Signed-off-by: Hristos Nenkov<nenkov2004@gmail.com>
> ---
>   drivers/md/raid10.c | 1 -
>   1 file changed, 1 deletion(-)

Applied patch 2.

--=20
Thanks,
Kuai
