Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966661;
	b=kRoF5JsXe3jSA3JuTKoD6GUmyODyxzpUiUnh/335v6PdJYMaOT1swXgIhRVv6isNNZKJ
	 jFedEEkOcQTYAi6JogBwCXKCAqZQwmVyy+HcCDEcDqO2A3cR1hb9KI6ad3kewx0sD90bF
	 O7Nyfd8zVbvSgtiJhyGYik0Vb4PDmAwL8Kl0siCJf3z4pbdSkWzGsuCxQr52FWInUQzCN
	 fYi2s8gtMT9fRL8IM+ZxsT46VVrA4y3C9OXURW1BZpBvHcMrsmSyCrix7hnrFI/BQCabx
	 jdqhmwlwQQmaJQ5aBI5DjR5lcJFGdVGtTtvYnpqfNy9DTn/E6a7Ap+Y4i5Adoiu7ZGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
	b=1IR3i6EZjdosNdHQcpiwwsSi+H33gKc4vaBMjb+Z87xOQq6qtaubeHCQ6W/DwjJUgTUh
	 8ovJyTtLvDBTViz9+IB6hlnVU4LwVxmwvobu0DgoQPsqt97n2CtozG+6AYmqhMEMyA21k
	 za3TBTGQNUUC9HoJmUEHEkmhCIlbKEAk7IyyXtD7xNPcA6yE1i7GVxJ3LkSlwEbtPTwtx
	 wOyFN+TuM1P6jE+t0hLaQfvZTNsiD5aZ0WupHfG+MYQ8gvzCjtXqyIbgY0tv7yD0Nrhz/
	 /DE+Xvm9N6PeBtihpLdpIfta/R2HhIR2bQsX0Jf9ERKYG6/+AulRXzXwk8pdHhHKP7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6T8fC6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02904606A31C
	for <dm-devel@lists.linux.dev>; Sun, 29 Nov 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02904606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6T8fC6
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d2b4a99d4so93380491cf.1
        for <dm-devel@lists.linux.dev>; Sun, 29 Nov 2026 07:37:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966660; cv=none;
        d=google.com; s=arc-20260327;
        b=oSb11Y6WAgaMSFRi2e+9eOHAGN8Q3kDQdSLdSoUNxE1GIUONuuI78piM+sNo1wl5jJ
         o9y8UtGBqubLTSmTm/sZLp7f9/TyYr6VRa+7nRujs3kVbzj6iFnFsTxYeo8CdBZocuBF
         ZQiVH+wCQSQljWrWWWOKW2MHdPctXpm+H3MtkmIQJ9ax38hKwysl13r6V7G9DppY2k0v
         pLocjeP9XYDGkwA1TQ5YcykUqLjKe/2uOiz13t+A5h45OyiBRSio89H4z4qCUQZ6mbvq
         UJQRKdx01jpIwQy5lLIh2EWIz+KNETfvSh8AGzPF4eM/fyfrXyUHEW1+orberX6uJe6y
         4JhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        fh=TvUEMJVFjqt8Mgey2l5WKsnkBz6C2KpHpBNCFBe7qpY=;
        b=GT2F9VbL9xhjrRAeGTAQH2xJKqpCxDtc0MgP6bx1Iug3hqntIMgLclH+l1vNzxni06
         /z4RaBlxRm4e2XzHzNnOLcdolKnTU2u9Ykjj6Udz6ICn0fOuIgcBaABzJlrqxPvtQ5cn
         GK12bYo8wD6CFnHTyysGUzjwJawUXBHjs72FaYW5l/MgXcfOu7hJYPO4oI2ghhpMmCV8
         NL2nRMynfarphYD0atas+ZyPB1GlWLc/NgMdg7T55zW3x/YgF9fwmv6uCuxXsmEq28O6
         46q8xR1bZW4/UYIK2q8gfYj+f1vDXDmKZyPlRiyfW9GVY05dDnHcNuOhANgh6HPioI2n
         18bA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966660; x=1796571460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=gF6T8fC6ySu3TgygsQ9ZGIVrPtR6pD4JVPBoQrwsUwbLkhPyAhcYi5MHzyyfZ0zOe8
         1rcEcZWaaFnNKD+GfYeKXkm1zl4ThpyWKsYxugo+IMCG8x56E2siRbBz9PqylCHeG+d0
         DfYd4B+SkZ7raamICjKZIVvRcxNDGgdKZCwSJEXfCabycYLV297KfE0HhUeFOyxJMYpu
         6OJmkge+ohES/jplE9l5cnBMqSF9pf0TXzzG/Cg/qb1OCpM7CIuJ2N2QHBf6UaVBHUSn
         rti7Ziq8Q/EyAG2yU4p7abODjAYwyZozN+OCMZTwc1CnnKiwDMwmnool0kNs1Qe97bgm
         zwjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966660; x=1796571460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=YIg69P7KN6uMNuKdRPIvR6n9W4ZxOxWpKBNmE7d2jNPXI6T89yvMJ8RdS2+mk7CU/u
         KxbQBJyyYt7mhHyzwyTCHKdtFhaLQC/XxytAAd5Ko9uRGQRrA+aXpQWM1YQusp1sazLh
         V/jikZJwjltRrWc1pkJ5lbp5T4nYFwaej31gQXCjGd1McV7iZAgNLKE0FEfGFXd8lOop
         B4GY2/woqPUHCmk/b+AYdzGbUAYUTx8fAJ6hxUX3tORNoFii/t4b8QbMtv7qzx+kRhwt
         0W2Y8ZodQC62w7A/uN882uS83G48k/3oedq6552TYVU8wwdburi6nP2Ew4+ZFc4OPQYD
         lunA==
X-Gm-Message-State: APuU4Z+IZeoVJuwjn4WYomwRp/n5p0SZVIRhTgmhzjzmpSR4TEJTQ98u
	4BaZF14i/lSCQb2/Nd19lq/OuH71QEl8e/V7XMPvdKrjgfcL6KYJSScz0Vs1VcRXdOkPmyGN06k
	I5uvnFASdfpLCJgZ6gmM+SfCd3YCU4xw=
X-Gm-Gg: AZFdTZdvPCgPopJ1aag2S/673peD/JnJtyw/S32kUut8xXRgS1lhIipKJzjn3ElkMdP
	OvVYRYElKQjw7hF1oszpboC/DLeuRtl8c0b3r1zUEJdEj0lW2P/IjCH4wnbHOU489dZIkFVJrfC
	TQtto5T+vfJUWrAMCm2D3s1Xj/JLdRsY42azujZ/9p/IgqfFLpdZ0IjiISDhPLSC88EZJiSySuT
	YhEI7aw5dV6jkKQ3+p93ozXGJxWvIkJhzOIGIF3aPJGiWCCHhDTyybMHG8sejiGQnqsnmk7YFV9
	g0zX1UxY8TCxGVYXy3FMFjDSHP4yOXiA4cOdH7zrIJ41LxH2G8rmVvfhmg7+WyzFvll9PWgLp8R
	Uga04PggW+8t8v5u6IDGaFs92GjVFHuzNv3w=
X-Received: by 2002:ac8:5fd1:0:b0:535:70b4:3f7c with SMTP id
 d75a77b69052e-55d76ac5d1emr558112211cf.66.1795966658971; Sun, 29 Nov 2026
 07:37:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 10:37:38 -0500
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: nenkov2004@gmail.com
In-Reply-To: <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com>
 <20261120111757.4705-2-nenkov2004@gmail.com> <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
Date: Sun, 29 Nov 2026 10:37:38 -0500
X-Gm-Features: Aa3M54pE_ewnQ1mMwB4ZHTHUhiSCabxjsWtA2-6NgJwB6onmkfAoM9Q4AKPFT58
Message-ID: <CAO7_G+xnh4AGdYNM-a7dyYh6LmRtBoSGvgo_pKiZ76cDbP2ddA@mail.gmail.com>
Subject: [PATCH v3] dm raid: Clear MD_RECOVERY_WAIT on reshape setup failure
To: yukuai@fygo.io, linux-raid@vger.kernel.org, song@kernel.org
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	magiclinan@didiglobal.com, xiao@kernel.org, neil@brown.name, agk@redhat.com, 
	snitzer@kernel.org, mpatocka@redhat.com, bmarzins@redhat.com, 
	syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Hristos Nenkov <nenkov2004@gmail.com>

rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
from running before the table reload. If setup, check_reshape() or
start_reshape() fails, raid_preresume() logs the error and continues
without a reshape. There is no reshape-related table reload to wait for.

Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
reshape setup succeeds.

Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fygo.i=
o
Reviewed-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Changes in v3:
- Add the Fixes and Reviewed-by trailers from Yu Kuai's review.
- Resend only the dm-raid patch. Yu Kuai has applied the RAID10 patch.

 drivers/md/dm-raid.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index ac019a0f5..e132951f3 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)

 	r =3D rs_setup_reshape(rs);
 	if (r)
-		return r;
+		goto clear_recovery_wait;

 	/*
 	 * Check any reshape constraints enforced by the personalility
@@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
 	r =3D pers->check_reshape(mddev);
 	if (r) {
 		rs->ti->error =3D "pers->check_reshape() failed";
-		return r;
+		goto clear_recovery_wait;
 	}

 	/*
@@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
 		r =3D pers->start_reshape(mddev);
 		if (r) {
 			rs->ti->error =3D "pers->start_reshape() failed";
-			return r;
+			goto clear_recovery_wait;
 		}
 	}

@@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
 	rs_update_sbs(rs);

 	return 0;
+
+clear_recovery_wait:
+	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
+	return r;
 }

 static int raid_preresume(struct dm_target *ti)


On Sun, 29 Nov 2026 15:15:54 +0800, yu kuai <yukuai@fygo.io> wrote:
> =E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:
>
> > From: Hristos Nenkov <nenkov2004@gmail.com>
> >
> > rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
> > from running before the table reload. If setup, check_reshape() or
> > start_reshape() fails, raid_preresume() logs the error and continues
> > without a reshape. There is no reshape-related table reload to wait for=
.
> >
> > Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
> > reshape setup succeeds.
> >
> > Suggested-by: Yu Kuai <yukuai@fygo.io>
> > Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fy=
go.io
> > Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
>
> With following tag:
> Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
>
> Reviewed-by: Yu Kuai <yukuai@fygo.io>
>
> > ---
> >   drivers/md/dm-raid.c | 10 +++++++---
> >   1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> > index ac019a0f5..e132951f3 100644
> > --- a/drivers/md/dm-raid.c
> > +++ b/drivers/md/dm-raid.c
> > @@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >
> >   	r =3D rs_setup_reshape(rs);
> >   	if (r)
> > -		return r;
> > +		goto clear_recovery_wait;
> >
> >   	/*
> >   	 * Check any reshape constraints enforced by the personalility
> > @@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	r =3D pers->check_reshape(mddev);
> >   	if (r) {
> >   		rs->ti->error =3D "pers->check_reshape() failed";
> > -		return r;
> > +		goto clear_recovery_wait;
> >   	}
> >
> >   	/*
> > @@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   		r =3D pers->start_reshape(mddev);
> >   		if (r) {
> >   			rs->ti->error =3D "pers->start_reshape() failed";
> > -			return r;
> > +			goto clear_recovery_wait;
> >   		}
> >   	}
> >
> > @@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	rs_update_sbs(rs);
> >
> >   	return 0;
> > +
> > +clear_recovery_wait:
> > +	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
> > +	return r;
> >   }
> >
> >   static int raid_preresume(struct dm_target *ti)
>
> --
> Thanks,
> Kuai
