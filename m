Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179250;
	b=yJ6PoSGlZJldCRUM12HX1mTdNMsq4EazCucpai53YVPQs0mvGajc9JBYiaUpWmytGIF7
	 BBYVXusG3nUnifA9z3zK2fU3C3gXo4eO9fcYb8L8AFoiBB9ivGdarpGyVpUNpsEMxxeG4
	 SOnyn4oNHaAoKBmOo1Xx1/dlpRUO3eUPnFN/3/j5Xi+cy6OWYQLmpttmn99g2vCln5SEO
	 NzJopVHuq0cmYW7rB/qum9B/F7dG/kejL64QKykub7093LYz97GozORSjTbsyj4+Fk8qJ
	 vkHxy/CGYeX0SFTrcMGWfO8zeuT/l5DKdaN7O0ZyxKqP24V32PngWhsDqgcIOWh1hDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
	b=OdJdkNNQxoTi9M5pUqBtgkUhotVz9IVe/Xgt9WJEdJO0Zuus29VV/mcpfTYlMi3fJsSE
	 mvXYC5Jtv5RdKAEVEEdY6MOG08vam7/I+7qjoS4DehnD6WNK8dqB2Ix1Lu7zpMwHxsyYt
	 jQO5A9Asr6DbYHDkdzAbyu4ab6VCOSyi+oo+dcWD5xPGmXEmUgVeK95yTn3bdS4U6JkT3
	 658agT2VVH3cNrZq+Fg9UlJEU31xKb/qQN0jQldUmajsRHYbk7djjilxWhDEP79xhF8Ga
	 2QWK7FJGOLi3Y/IQkZwr6GhMkYmD2HpfnGomW7uIJBZBX7BHRPrLK3o8VoFPFpYwa4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DHLTwk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D64606A680
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 02:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D64606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1DHLTwk
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d02cee5554so1942927fac.3
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 18:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179248; cv=none;
        d=google.com; s=arc-20260327;
        b=OK0lai24msxp43hlyx0rwrrsPl+rPkwWgWypvVAnYwbHw1hs3tSuhkzID9a22J5b/b
         /duXsyMF165MrDT7fI5H1GSKun7r7Su53/JFsxmeibUhMe6ERksD0mWvHbA4WS+IRrsz
         h2HSr0CZFD2lmTYGfTk2sQVAVaDTw1OoqoQeXBV4KMK9qcBQ+/t9OCr32oWomLmGp2r9
         HKxnM0lB1j4fcDsiEj/L5L3+n+kTDQc6Il8H0iKeDa/ArP5HOwUzRlh/YrGuPpfYZx/Z
         Nj2on5AUyoXXvcCUQX5/8s7U6ZktnZO/yW1/dcNOyArAaRuo4KHcor10GoKaOUh1qiRW
         6cLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        fh=L7zUZHHyDnMF9J8CYRix+uSeTFlD6O59pPnMzPPPFzU=;
        b=A+i8lvR0xt8j0mzRf0Q9qUUJWLStEyROSLCmibTlHkbEPQGv8NRBDLGpT+LrDNR9VY
         x+zC89Ro+4fEuoF5pI8r6Vn+QDMxrsjU/pyUkHdkJMqCHmRN4gtTwv9axha/zOm3nImN
         ug0erg1S+Rr5ibg5dPm5vDzzhzrVmfUwCis+j62TkZQp7WuliXGwtMSmA9fJobtYXmAY
         1Ot7dsAXNZRPijivHpT5IhNCjfErlAEue5Dho8bzWNKYUxVvzlNRGzd+vxUtjuH6oMJs
         4blzH+W9Xm/KxqlAj7/35p18umV/nEzVRPdl3rG2IpHP9uGvK+BDXtlYGdCYa7jcOl9Z
         IJ4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179248; x=1796784048; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        b=M1DHLTwkRqFNs28xIitCWSs52AXNErn3/mfGHNDoB6OTwH/MqgvEciTGobg5P55jwZ
         znMxoWiM/7pC9F4XPXMnMP6E9AOFyvTvs+G61yX6T1vIIS+ydsBcDGcJZtYWuouP261F
         G9D77OlUO8ZtOdzNFOvJPcbGeGN1AynR9/FGrnmbJETDuEzRHHS6nfl7ResdXhyGR9aD
         rEa2dPNoBWwiKuHkQs4+f0KUasQYrBN3qDhN+TNXR74pSeTVkt4PBG9MGUAjwHsqb2Hk
         hrkL5OXe/63rp3DHZNXXaqLhQrzXR8n6FVatkHKOqFVMp1qQh3k695XRZSa+ZuqJh4eE
         tHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179248; x=1796784048;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YEriiBzk/M+B1XO+eN1IfanT/OymCrAXxDk9todHgrE=;
        b=WkeFXg2JxnaBKgXTQqQkv9SHfZfCyu/qaLO6068XG/nHHTa5cvGRSlUU/bhLZSymZc
         bQdMTezW1WzhVdwcNUgEIdYMuuDkFZZhce+rHFQOr85OqH7Z3R7M5GuexWmzObC5wu4H
         q08qqxyi1iPqJKyYX4Ba4hJDewn7S+XF8peRKpxRwd/Hgytomj/RUqtxxHhUYncZjVia
         Ii6JAQtNyeWGYKwnycVTBQCJ2hLZT6jFs4hkbqQLiSWErxkkQGpDgwot73+/us2KUqdX
         YWxqbV8V1YY5jjy/MzA6I+sIeE/J6Yi+Y5LJ22lhwN8Ks1ltfSfz2d9WQffc3RJm0lI6
         FW8g==
X-Forwarded-Encrypted: i=1; AL+hErE7zj2X7Z4cOHf0r8iYzGkYovDtXcA7kMSnriM/jWsDHVB0NfLuZPk8C4hormDyJ0/0cDLkUrv4rA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Gr3kpTmOnxXElHW8jIDS5rXdA5wdDtoIVyb46/AvvoZmli71u
	Z7991A8luFACePzChFN338r60+WoIbM2XW1HRL7o8YVYLJH8cBKxTXuO+exNuE04cNFwR+YLdhX
	f+ELCtTwisDBBzVnEQRG/A9ehPBajsBs=
X-Gm-Gg: AZFdTZe5Qtc9s8zmteesV20X3+a483PX1SIXuZurswz1Zocc3SmJDNviY67oLlH21l3
	cOzVuiR2rTNAA/vYUf9EeP5xycY2OuI4lmJFfaje3tK/aGWDB5vw56Ir53I6jsOPAmqgMeDqsbB
	XCx1DRpWKHSOvSRSaAJHaGoDdOnsgMOdNAtrasLn2TffcND8YXuZ8rbm9nGJZKwArcU31oM46U2
	knJLIDigUPrCp5cpj+Pi1UR6PF9ArfYAhpFKlWQFCP9GXHkFAt8xMpvanpSOxIoWDdhVYi52pyc
	/9b0xl41nOgEunqvn6UNx2aWke6USz1mz10VJHOsN+W59NGderx/+7zkpJ533bhWuF+fx6W35TB
	1DEUcSlNkg+MaKvCJmHuBRACjuznudgzE3fJO/YcUVXbGjyxB5dRwbtmZI4MOpARyTZrGFUqmyY
	wPu9TIrwZpWSPmzmk2n6wpVLDQ534dEuN6Ay8NmQRX2FrRJs2sgvPhq0OwJcfq2E4KTcO2o1t1V
	AZ0JecA3KX0nIWoLfLIJQ3fhl1GGOn0YYc=
X-Received: by 2002:a05:6808:c236:b0:568:39f2:1254 with SMTP id
 5614622812f47-57a0b6512b7mr39311563b6e.47.1796179248596; Tue, 01 Dec 2026
 18:40:48 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201072532.68398-1-yupeng0921@gmail.com> <20261201072532.68398-3-yupeng0921@gmail.com>
 <sashiko-outbox-242797@kernel.org>
In-Reply-To: <sashiko-outbox-242797@kernel.org>
From: peng yu <yupeng0921@gmail.com>
Date: Tue, 1 Dec 2026 18:40:37 -0800
X-Gm-Features: Aa3M54pAXoFhUY6nGhscEYU5i4Ydkdtb3l5ev-idGzvEsHaSp9pI90Z3X2L-Gn4
Message-ID: <CAG3TDc1n48h-uh4E9hEATaeSgV+dzc_ZLA-LrZZGH+4q15bLqQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] dm thin: add wait_for_commit pool feature
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:52=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dm thin: unreachable aborted-changes check in
>   complete_discard_mapping()
> --
>
> commit 6186cc8a4374967ef907958ccb4e31311f078113
> Author: Peng Yu <yupeng0921@gmail.com>
>
> dm thin: add wait_for_commit pool feature
>
> This commit adds the wait_for_commit pool feature so that writes and
> discards on thin devices with uncommitted metadata changes only complete
> after the metadata transaction is committed.
>
> > diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
> > index e695fc356c4dc..6485c19506e4d 100644
> > --- a/drivers/md/dm-thin.c
> > +++ b/drivers/md/dm-thin.c
> [ ... ]
> > @@ -1065,6 +1085,40 @@ static void process_prepared_discard_success(str=
uct dm_thin_new_mapping *m)
> >       free_discard_mapping(m);
> >  }
> >
> > +/*
> > + * The metadata work of the discard is done.  With the wait_for_commit
> > + * feature the discard is completed, and its cell released, only after=
 the
> > + * commit: until then no other IO to the range may see the discard.
> > + */
> > +static void complete_discard_mapping(struct dm_thin_new_mapping *m)
> > +{
> > +     struct thin_c *tc =3D m->tc;
> > +     struct pool *pool =3D tc->pool;
> > +
> > +     if (!pool->pf.wait_for_commit ||
> > +         !dm_thin_changed_this_transaction(tc->td)) {
> > +             process_prepared_discard_success(m);
> > +             return;
> > +     }
> > +
> > +     /*
> > +      * As for a FUA write: fail the discard if earlier changes to the
> > +      * metadata could not be committed.
> > +      */
> > +     if (dm_thin_aborted_changes(tc->td)) {
> > +             process_prepared_discard_fail(m);
> > +             return;
> > +     }
>
> [Severity: Medium]
> Can dm_thin_aborted_changes(tc->td) ever be reached here when true, or do
> discards instead complete with success after an aborted transaction?
>
> td->aborted_with_changes is only set by dm_pool_abort_metadata() via
> metadata_operation_failed() -> abort_transaction(), which immediately
> switches the pool to PM_READ_ONLY:
>
> drivers/md/dm-thin.c:set_pool_mode() {
>     ...
>         case PM_OUT_OF_METADATA_SPACE:
>         case PM_READ_ONLY:
>                 dm_pool_metadata_read_only(pool->pmd);
>                 pool->process_bio =3D process_bio_read_only;
>                 pool->process_discard =3D process_bio_success;
>                 pool->process_cell =3D process_cell_read_only;
>                 pool->process_discard_cell =3D process_cell_success;
>                 pool->process_prepared_mapping =3D process_prepared_mappi=
ng_fail;
>                 pool->process_prepared_discard =3D process_prepared_disca=
rd_success;
>     ...
> }
>
> Because complete_discard_mapping() is only called after
> dm_thin_remove_range() or dm_pool_dec_data_range() succeeds, and both fai=
l
> once the metadata block manager is marked read-only, this check is dead
> code.  Meanwhile, any discards processed in PM_READ_ONLY or
> PM_OUT_OF_METADATA_SPACE mode are completed with BLK_STS_OK by
> process_bio_success(), process_cell_success(), and
> process_prepared_discard_success(), even when wait_for_commit is enabled
> and their mapping removals were never committed.

Per my understanding, the check is not dead code. It might be true when a u=
ser
sends a pool message.
If a discard is processed in PM_READ_ONLY or
PM_OUT_OF_METADATA_SPACE mode, the metadata is in read only mode, so
we don't need to worry about the uncommitted mappings.
So I think they are not problems.


> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201072532.68=
398-1-yupeng0921@gmail.com?part=3D2
