Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662171;
	b=UKzqzYQT+OhDiMkaiUpWfBIlFqMEzmhzTXCEghpxp7N4dpeOe1DRcUOYhoVAdaPwxyNA
	 52M6sAYmcW9/U88CPwVMFhV2xGFtyv2+Pgquu60S0NjAGxqJd8cSodNy/T/efyP0W3nEy
	 J8iGJP8JDU+xe31cYL3OnfRGmyGU0fecXRGCOCIKBT5pAC7hJN6XOf00MlaPozcyoZe5b
	 aaH9YLlvCf/aVGkWxC/+ELRZzKCxws5N0woSMlw3kjqo/vrQ9IRK841krwAoQMxvY5OnY
	 eP7B0u/zDYgtDr7/ssBtWl9uwCdbUF8uBM+7Iwb4Ltec+cge2nT11kc5W7GHwfIzvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=DGMwuWR17rB2YAn6DNCGcaZ84Nm2lpM/D5UMVVfSJJQ=;
	b=jaCmgEivcNGQnK8ZnixNb84ucl+aUGOR9hNWipJtWP6utTZtSqq3CKRqL105e5HX35VJ
	 BqfDL+E3S9GxHTJ+F3mkDamvcRrOlF0hMC4l6NTBmLtNkQA98u56XFU/juXOCSaUruhxz
	 SgsGOfTz0JWvgZMGYs254OFyA5IFUrQ/GOkFFq5j24mOtLBJaNqUhylkCoh6GZuUHpStJ
	 pRazlwViwXgi2igHQpge0MtzPdfnn2COrpT77Gvf3QINltmvpoxYgJyg9LDMvcKmtqsL5
	 zxO3NoiaHqiXl4IRglTkjx9gkozhwe7qksw6gyuiSKQ2CnrgXMt+clZoZhyp8RweBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N7L9MdTo;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578DF606A31D
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 16:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N7L9MdTo
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2975324f8f.2
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 08:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796662170; x=1797266970; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DGMwuWR17rB2YAn6DNCGcaZ84Nm2lpM/D5UMVVfSJJQ=;
        b=N7L9MdTo9a+JMzZos7Dt+MfExAF+Mhiz4jIznc2DTHeIfDZl1sspAg7WuJ8rMZQZcG
         hJ0oR38WciM8C8LZgxvLA2lyfR5WVmOLGxxf/zKl/aLYoy02xEpDO+G5+YDgKsNgn9/U
         v+qLhdUIs99qqGOh/K3cBCqQ4+KfFvoQcvyxvbypOijHBm8ePDZ3AqsEcDZN05Zr85QS
         pZ4qI7h4YBhTKCjw3I6xKYVc6Vt0I+tAk8hEVCezskEN8wyDywp5Gi9omeQri3+cwkg3
         h/Lq0NtGRx9ZScObLP31VVErNP7GQxwQAf6Mjp5ka4SIhMviHzoak37GOOh/OP6LLJwU
         9lkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662170; x=1797266970;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGMwuWR17rB2YAn6DNCGcaZ84Nm2lpM/D5UMVVfSJJQ=;
        b=wljWlZnRv0kv+YK69hzSA9RytlqDUCwIVVufuA5EHuMcD/mtuB3a9WS1HpCF30Xiw4
         LjkXV40cIebtUKyTLcckB0G3OifMEvxRjO7a3WxbmP4S9O5uXJfBT7cAWAT1l8oem4Y9
         0RIci/nfTO38541lGiQijghrgtkvjnWAR+XGfjrLMwaq5U1Q5mXcqFpl4iZMfCQqIQ9W
         KPqEAOn2ASU4FLD3Qt4M/d9/jIOOPU0/zW0ZiESN8hqBYVoC0i2kEw1FtxzjN3U7TjWT
         cvPPb0wjgrH58hpq2Z+p8WhtjmHvuShoEk7OKZWmfpm8qHyIv759MQstR42LMTD+J/dc
         xYog==
X-Forwarded-Encrypted: i=1; AL+hErFtQaC8AMiZGZOsZzGeGcoMYD8GPIn+uXmMfXNM6GPI0asAC36G8FDCoBgRf5+l+NtOwWsN2OE3tQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF59kseTvElqrnaIOfu46fPK17m7pZeQHSVY4SpWDGSfDJcMDVZ
	YrXrnwkbYQ0bG685issXjN4llyCk2p6H61vg27jaY/dWF/8z7rSbiW84xDV5lgnpg9o=
X-Gm-Gg: AZFdTZd6WrvZcQdi43NkyGNqtvlk5KJzKDMvxWDzIG2wfvM9axK1dRLJo8rHY8WFw2k
	cMIpGrTBMGNfA1tXJocrWn5jLibLJ0JlaVrEiwgHRQOost0cQoyNDrQYgKh6UI81fKUAoACMvnM
	Q8OqB4AWxrbgEbqrt252CcoxGYfHVBBrjMXt5ANBnjNQy8qFk5/FgWZyPkFKxI2ay1KGS0t5lY4
	h0re4iN+lLASe36ufDG0YiBAFnjNBudfbTQAkj1LM19QDOCcjNTXPaRdw/Bm673+rbfXpt0MQ0F
	x73O2kfF+aAFWshDfYDRdp9V4QLUtYMWL7MDE7OWRLN6eSnulVIhkg7kpCMplU8xovK/v81s3I2
	0sgdiIuF+ROEunwrOjf8YetlD8ApotV7Hct0QLks7/AarejJNNi+hwECn1iO6Oqb8tTV+3oNV9E
	u3Bpb3DquDkdPjPNuvO20xfQVrg8HeTAK5ByZYpSxGwvAtF5hpznxq9sj7Eyl3R2HK+K4I1eEok
	gQ6k3/J+RsTEJ4o15oxM2V+S/7phjNbG75X43xDEviM7pxYNZ1sj7KS5FP0+9aRX5gr/p3ncIvh
	xZESaE3h/mpKdVKyKRHXJwFmjh5R5m5YG1Qd6EIXcw925t8qQLZ//gkxkwy9q32ETjmsPFDWBTs
	+ErBslfbzCJ5Xp0y7MnYffFyuOvJ0gsdx3w9SsYtmfQcr9PAP5FhoGp01zVMv/bHarbJkpl0ys4
	Dq
X-Received: by 2002:adf:e194:0:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4d1e263e9d1mr19741040f8f.7.1796662169468;
        Mon, 07 Dec 2026 08:49:29 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm25098425f8f.34.2026.12.07.08.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:49:29 -0800 (PST)
Message-ID: <80917bf45031fc270d1c7576c1864ef2b93435a8.camel@suse.com>
Subject: Re: [PATCH 2/4] multipathd: add infrastructure for uxlsnr waiting
 on events
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Mon, 07 Dec 2026 17:49:28 +0100
In-Reply-To: <axbUmqsOlu5v_ULi@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
	 <20261126052434.725762-3-bmarzins@redhat.com>
	 <179569332052.310906.11503714620320054070.b4-review@b4>
	 <aw2qaMZPG0gSeI8t@redhat.com>
	 <80de57aadab3355a3003283e50234f8371358e49.camel@suse.com>
	 <axbUmqsOlu5v_ULi@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 10:45 -0500, Benjamin Marzinski wrote:
> On Mon, Dec 07, 2026 at 03:40:46PM +0100, Martin Wilck wrote:
> > On Mon, 2026-11-30 at 11:55 -0500, Benjamin Marzinski wrote:
> > > On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > > > There are multiple things that can happen to multipathd and
> > > > > the
> > > > > devices it tracks, that multipathd only finishes handling
> > > > > later.
> > > > > User
> > > > > programs may need to wait for these changes to complete
> > > > > before
> > > > > continuing.
> > > > >=20
> > > > > This commit add the architecture for waiting for events to
> > > > > occur.
> > > > > A
> > > > > future patch will add the ability to actually register these
> > > > > wait
> > > > > events. uxlnsr clients waiting for events will put themselves
> > > > > on
> > > > > a wait
> > > > > list with wait_for_event(). If they exit early, they will
> > > > > take
> > > > > themselves off with stop_waiting_for_event(). When the event
> > > > > occurs, the
> > > > > thread processing the event will call wakeup_event_waiter()
> > > > > to
> > > > > remove
> > > > > all clients from that wait list, and send a wakeup to the
> > > > > uslsnr
> > > > > thread.
> > > > > This works via an eventfd, using the same code as idle_fd
> > > > > currently
> > > > > does. Waiting clients check if their event has occured by
> > > > > checking if
> > > > > they are still on a wait list.
> > > > >=20
> > > > > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> > > > >=20
>=20
> [...]
>=20
> > > > > diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
> > > > > index e92784e..0930691 100644
> > > > > --- a/multipathd/uxlsnr.c
> > > > > +++ b/multipathd/uxlsnr.c
>=20
> [...]
>=20
> > > > > +void wakeup_event_waiter(struct list_head *wait_list)
> > > > > +{
> > > > > +=09bool have_waiter =3D false;
> > > > > +
> > > > > +=09pthread_mutex_lock(&client_wait_lock);
> > > > > +=09while (list_pop(wait_list))
> > > > > +=09=09have_waiter =3D true;
> > > > > +=09pthread_mutex_unlock(&client_wait_lock);
> > > > > +=09if (have_waiter)
> > > > > +=09=09wakeup_listener(wait_fd);
> > > > > +}
> > > >=20
> > > > This function "wakes up" all waiters, even though the waiters
> > > > may
> > > > be waiting
> > > > for different conditions to come true.
> > >=20
> > > The way this is supposed to work is that there will be a list per
> > > event
> > > that a client could wait on. For removing paths, for instance,
> > > there
> > > will be a new per-path list_head (well, basically. There is extra
> > > issues
> > > I want to deal with in the wait on addition and wait on remove
> > > code,
> > > which I'm still working on). Multiple clients could be waiting
> > > for a
> > > reconfigure or a device to get removed, and we want all of them
> > > woken.
> > > But there shouldn't be clients on a list who aren't waiting for
> > > that
> > > specific event.=20
> >=20
> > So for every class of event, there will be a separate queue, and
> > also a
> > separate eventfd? I am fine with that.
> >=20
>=20
> Only one eventfd. There shouldn't be many waiting clients, and the
> client_wait_lock should only be under contention if another thread is
> actively removing a client from its wait_list, so it seems fine to
> have
> all outstanding waiters check whenever one is woken up.

Sorry for being slow. I am not getting the concept yet.=C2=A0

With just one eventfd and multiple wait queues, you have to wake up all
waiters on all queues if any event arrives, no? But usually only the
event for one of the queues will have arrived, and AFAICS we currently
have no mechanism for the waiters to decide whether the specific event
they were waiting for has arrived. So even if multiple waiters on one
queue are waiting for just the current event, the waiters on other
queues will have been woken up prematurely.

Thanks,
Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
