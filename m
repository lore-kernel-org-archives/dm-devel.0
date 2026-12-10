Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939966;
	b=lWRoXZ/aw9S+xwPFQnlkeMp+qp9yw4kbI/3yF4fbdyAGXFNIWcZlWT7cYb51dhpHiNaM
	 AK/5qCFbyBaB5lZPcnarlimDn/NERM0YicmAki7/S8AJRGebCPXWKRcK7vzrPMLgesBQD
	 02dvVTNWt6tlS43BD4ZdXhnBTHRacLVtSOCRFDWUlr51ZBjjSGgz9iNRAdEj+7Ledkez5
	 pl436VuHyTPdP4T0mLqxY0XiHX6Ih5BlFnNcGjufKL6HpRMVsUdNOZkxax0tuA5RwfPY+
	 KQYp/2/3k2njWgxRSNiGdge3TDq6D26W0Xh5OdGhX5WGrfdH2HgKiL6ZtCGOSKiPN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=t+eV1ZnRsfgcf2F0+C9dLDnDF/pR3Vc/nmKm4QJKKQk=;
	b=jAlN+ikvzVbhC7iKjOdddNRDj667YuGlmW91PgGyB1Oi+iC7u1Kp8FQ7xsaSmNwaIu8X
	 knIscV+Idqcsbe+K13bYs8aEY1jZuaPN3yLxrrQAXVCdJzqysJoWHyrr6TMvyEsOcUdd0
	 csGIlqP0uyfNKhvnQtEm7K3BjiRHlB3R9yEvMjTJqcdwRKfVzVSGrqmMDtl1OxEnXQCOb
	 A9QCW0GyDCRFMVgNLtwJgW9G95FubCjeuJHgg7zCXFiudCY31n5pBltqcJ5hAVYa5pMMc
	 ke49D9TunNYouwblje92uxY8GV9k76EalbHW1E1nWCppQvCupQf9RUhrnN28TBZtKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cb55swCA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78515606A31D
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78515606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cb55swCA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso565795e9.3
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 13:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796939965; x=1797544765; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t+eV1ZnRsfgcf2F0+C9dLDnDF/pR3Vc/nmKm4QJKKQk=;
        b=Cb55swCAHuVRJaY4OVLwpGuF2ZyqmIosH/Cx3GFQcip1GSygMeZ0xr6mpOAH37+iGm
         JaxoAD1uXVDv44faotd0Q2gecpOZutKbBO/T95ovw99uvhVDFXJes3rI0p0I5442i5Xk
         aULYaZkR89jVClUITndm0lf5+GhfUUIUWnyg8HTVu0WHtdiw9mAtJap53kJMZxj4xscD
         CErASB541fxzhVn64lPE0AstNCy3r7N8zXUFYYABnUT8144naF/piN2bH79tfoPF2PIm
         5ZNc/lyvsMpXIhsMSC+miyGQrWRYopgshur36jKXtpQVR8XfPLiFhRORzXpe92IFKean
         YKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939965; x=1797544765;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+eV1ZnRsfgcf2F0+C9dLDnDF/pR3Vc/nmKm4QJKKQk=;
        b=qdfSts7at+3M/hTXL5VN2TcHvhiWoDYMgGRb96JoR/o+SLOvIiNng6tfKdeK4YZc/N
         HQXyWhnhlIRi+QgnXdGeeMSZFYJATDRg0CiwuPFAxlmmMDdi4WG6tCHm1/1+tXDjPDZb
         WjSRWCq7/pwFO+OdEtEPVJD55RlcwAAAkPE2JFr2erWmn6IO/YDlMU8DbJozRo/+l6BH
         j/6SEgL7zWqCRmy+Qq0nAB/GhT+y0m/DsyeBitzbRavgHrsvWcH6MEyUlK4WL9q6iOh3
         H+cjW6G6Wxfsui6uHP54QtDHBzWB4xxMzrmJ9OHSykTyE0O5fNMz3AiMB/+jA3wPLJED
         7gUw==
X-Forwarded-Encrypted: i=1; AL+hErGMy6Lla1G4YZCgCyYar7v62i54MNrxblqh7EGxt+apvAU5IhRZa7B3plX1axt7ITu8ATpAPBN+1g==@lists.linux.dev
X-Gm-Message-State: APuU4Z89N5z7nZf3nHmrrdrMmu2g911P1yJiDygyTxb3TvVLd+d9j2Ef
	lNM7eKoD7sCvcXL/GZwq5h4jmTnFOWK2gbDSNMx4M7JFhrWTZsJga76qBXPJZzOIBRc=
X-Gm-Gg: AZFdTZfwgwf/c7lnIXZ6IB992Dvjr+s9FteNhUDmuL+wQbAGFcG3H9UyuLIbE2Yjqlp
	dPe021KXkgO/YgcC8EJ+CSvOm8WV1a7m3BkNDSfAJmZ7gZG/MML/H67Q1ZdnKORcOM5WMor86Cw
	aWOu5IlN0hws/ZitgZMfPk9c09oG+bPhNwirFMUTAO57eVeP0oSWHXjzdoXYRLIZGNIPTSrZKNU
	+xPGBUZ6siC4nIwOA0INGDt7eEJYJMW328gZC+dvdyxkY9/m2H4WUkoEtGWZpBHsMquJTWIDOzw
	8pMUetW1tJ4MPTLIS//MNfQevMZZcP4gMGZApM8flthCz2OahRGIsAOmTd5+le6zp0Vx07Q8IEO
	hr3SdeXLR9nfZP2XdXHRqEHS5AqPGQrOi7/C+M4m/ZiCM3JutwYRSI7R1AUWk0oKjRTyHCSfwgJ
	kZ1cAT/Fr3asHQ7CQYFO2tvUKaivyOyX9rTNgTUPERcWWXhT61Dgn2D2wjRg46xmFrZN0lg6nR5
	sNpdk4i93L4UapbtKtBsN/qlk+w63Kmv9vroIs45IeTyyVuS3sj9JeS7pqXC8LWqa5LiN/ALMw5
	WgougCEEVxsZy4Uo8/hSpSXl0i2cE+GgLc7vzFdDzJBmLAEny6iWp8ggQbHZLkYtgZstg8QYUnx
	ZquLfQMgRrLxRVdSq9/P2WDUy7xcc4PewEp6xhrJzVRFYS+ybtRNcsfTrLrkO6VbylaB4IF6AIY
	c=
X-Received: by 2002:a05:600c:4e87:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc27a30e17mr11724275e9.23.1796939964690;
        Thu, 10 Dec 2026 13:59:24 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm6356025e9.5.2026.12.10.13.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:59:24 -0800 (PST)
Message-ID: <70006706f119ceb0102ae39615b43dc229fc2269.camel@suse.com>
Subject: Re: [PATCH v2 4/4] multipathd: add commands to wait for
 reconfigures to complete
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Thu, 10 Dec 2026 22:59:23 +0100
In-Reply-To: <axsd9fPkUanDDb58@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
	 <20261202045918.224384-5-bmarzins@redhat.com>
	 <179685033926.875024.4370095061565814601.b4-review@b4>
	 <axsd9fPkUanDDb58@redhat.com>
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

On Thu, 2026-12-10 at 16:47 -0500, Benjamin Marzinski wrote:
> On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> >=20
> >=20
> > > =C2=A0pid_t daemon_pid;
> > > =C2=A0static pthread_mutex_t config_lock =3D PTHREAD_MUTEX_INITIALIZE=
R;
> > > =C2=A0static pthread_cond_t config_cond;
> > > @@ -336,7 +338,8 @@ void remove_map_callback(struct multipath
> > > *mpp)
> > > =C2=A0=09=09unblock_reconfigure();
> > > =C2=A0}
> > > =C2=A0
> > > -void schedule_reconfigure(enum force_reload_types
> > > requested_type)
> > > +void schedule_reconfigure(enum force_reload_types
> > > requested_type,
> > > +=09=09=09=C2=A0 struct list_head *wait_node)
> > > =C2=A0{
> > > =C2=A0=09pthread_mutex_lock(&config_lock);
> > > =C2=A0=09pthread_cleanup_push(config_cleanup, NULL);
> > > @@ -360,6 +363,9 @@ void schedule_reconfigure(enum
> > > force_reload_types requested_type)
> > > =C2=A0=09default:
> > > =C2=A0=09=09break;
> > > =C2=A0=09}
> > > +=09if (wait_node && running_state !=3D DAEMON_SHUTDOWN &&
> > > +=09=C2=A0=C2=A0=C2=A0 reconfigure_pending =3D=3D type)
> >=20
> > I don't quite understand "reconfigure_pending =3D=3D type". AFAICS,
> > this condition is
> > true if reconfigure_pending was already FORCE_RELOAD_YES when the
> > function was called,
> > even if the current daemon state is not IDLE, CONFIGURE, or
> > RUNNING. SHUTDOWN
> > is explicitly excluded, soe START and INIT remain. I guess this is
> > not wrong because these states don't matter for reconfigure, but it
> > is at
> > least confusing. Setting a boolean in the switch and using it in
> > the condition
> > above would improve readability.
>=20
> It just means that you asked for a reconfigure and there is a
> compatible
> type of reconfigure pending, so there's something to wait for. I can
> change it so that you only wait if you actually set reconfigure
> pending.
> I believe that's currently functionally equivalent.=C2=A0 I'm not totally
> sure what changing this gets us,

I just couldn't figure out why (reconfigure_pending =3D=3D type) was the
condition to check. A short comment clarifying the idea might be
sufficient.


>  but I suppose I can imagine a future
> where there is some other non-SHUTDOWN state where we aren't allowed
> to
> set reconfigure_pending, but where a reconfigure could already be
> pending. And in this state, that pending reconfigure is not going to
> happen, so there's no point in waiting on it. Presumably, any
> existing
> waiters would time out. There's currently no way to wake them and
> tell
> them that they failed, although I suppose I could add that.
>=20
> > > +=09=09wait_for_event(wait_node, &config_wait_list);
> > > =C2=A0=09pthread_cleanup_pop(1);
> > > =C2=A0}
> > > =C2=A0
> > > @@ -3657,7 +3663,7 @@ handle_signals(bool nonfatal)
> > > =C2=A0=09=09return;
> > > =C2=A0=09if (reconfig_sig) {
> > > =C2=A0=09=09condlog(3, "reconfigure (signal)");
> > > -=09=09schedule_reconfigure(FORCE_RELOAD_WEAK);
> > > +=09=09schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
> > > =C2=A0=09}
> > > =C2=A0=09if (log_reset_sig) {
> > > =C2=A0=09=09condlog(3, "reset log (signal)");
> > > @@ -4160,15 +4166,19 @@ child (__attribute__((unused)) void
> > > *param)
> > > =C2=A0=09=09pthread_testcancel();
> > > =C2=A0=09=09if (!need_to_delay_reconfig(vecs)) {
> > > =C2=A0=09=09=09enum force_reload_types reload_type;
> > > +=09=09=09LIST_HEAD(tmp_wait_list);
> > > =C2=A0
> > > =C2=A0=09=09=09pthread_mutex_lock(&config_lock);
> > > =C2=A0=09=09=09reload_type =3D reconfigure_pending =3D=3D
> > > FORCE_RELOAD_YES ?
> > > =C2=A0=09=09=09=09FORCE_RELOAD_YES :
> > > FORCE_RELOAD_WEAK;
> > > =C2=A0=09=09=09reconfigure_pending =3D FORCE_RELOAD_NONE;
> > > =C2=A0=09=09=09delayed_reconfig =3D false;
> > > +=09=09=09splice_wait_list(&config_wait_list,
> > > &tmp_wait_list);
> > > =C2=A0=09=09=09pthread_mutex_unlock(&config_lock);
> > > =C2=A0
> > > =C2=A0=09=09=09rc =3D reconfigure(vecs, reload_type);
> > > +
> > > +=09=09=09wakeup_event_waiter(&tmp_wait_list);
> >=20
> > Should we also wake up waiters when reconfigure() has failed?
> >=20
>=20
> Good question. Maybe I should add the ability to set an error on
> wakeup.
> Otherwise, we either wake them up and they think the reconfigure
> passed,
> or they have to wait to timeout.

Here, it's mostly about whether the wakeup makes sense at all.
If rc !=3D 0, we will exit_daemon() almost immediately, so the
waiters will be killed anyway, because the uxclnt is killed.
The way the code currently works informing the waiters about the error
would be nothing more than "you'll be killed immediately" (actually,=C2=A0
I think the respective client code would never be executed).

But error notification might make sense for other waiter types, later.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
