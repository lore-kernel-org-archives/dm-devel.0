Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330274;
	b=vg9povov6bV/gK5LBvn9grc8O43e0Op+tFTpwx3DcFRWzwlKM95xz02Pxng2Lt16ecJi
	 YlK2R/peLyckOJxhDQ3Yw4/DMaISgpw2lD1h80ALxzze5enlMnVBVtJ1uhFbrivXFSEoA
	 +iVlvfrBIDXxQwFFDbeqVT2bUx5B1MMXqRVGUTbwSQbELb18JXCt3JMQfz0DgPwDplhPC
	 PSzY2vR4PGAPrus6J0jaKJinO5leKoOemVxzsXENsgMZ4wuBqaGHkz9EpFa9F9JspPzDV
	 XtqvYkLXlsX8QqBp3ocPY0HZU278f6domUH4HGswyVEa5c6dH+I8XU7Y2/QOrIG3GIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330274;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=PPPfT5BoAzEJwEKYUcnOjx5/E0s+QuoMQAgDPMdiC1I=;
	b=kLydlg6y97HLulPtv2ObyKbq7FjeAxiBAuJhPzSUZJ3AyPXbTu3r7otXD3AixjTOosdm
	 pzanI675MzuPOoJZZ359/72GhXvaxspFs9iVmwUZGLrOXY55y9VUWGogy9ZGBxw7gZI+R
	 u7BQwfW5OiLOmcxA6tAGNmYklwTJxkYblD65Eoqc0u/3r4clhN+VY8lrXsFYfgZi+8gZi
	 oRvNUQdKz4j0vT/efk9pwBpSO5Ms3gwlcBJynvKGGQy75yi+MsHaigPiDgHi+GVku2dLk
	 q3yYVf8y3FF12yufvvmJY9aTkkKUCF2U8pPNID8hIRJ14z0Aa/FJjUMPiaqEdmq52eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cdDBFM9C;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NE+Gxttn;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96674606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 10:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96674606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cdDBFM9C;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NE+Gxttn
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C7E311F7C1;
	Tue, 15 Dec 2026 10:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797330271; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PPPfT5BoAzEJwEKYUcnOjx5/E0s+QuoMQAgDPMdiC1I=;
	b=cdDBFM9Cx9/QfitpO0mUrhGKZ5z1vpt+oCCf6lM3qykWxwmQiNy3Frw76VYpq8mIiMEIe0
	Iw/iudUU/oKZVgyMddETXzIzmqr5QZGuvA95/xlybJ4NcLTsx9jFvmOWhNDeUDuR2I0e7n
	R8zZxKaCpoehr8PbnygPBSjcMr9ZCJo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=NE+Gxttn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797330270; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PPPfT5BoAzEJwEKYUcnOjx5/E0s+QuoMQAgDPMdiC1I=;
	b=NE+GxttnS1kpoV2SaUV8Tdn62PmWKApR5XOqfSN9n/lhPQM5qmgtpgC1sJl474x2Lai9ep
	3yqLSmcmxyYb3NBhiPVRveoIfcONM2nE8RjmpMC8g4nErjf1+nGIVaAUPwmBJh1xvx1NH6
	R5ynKq3698coBNuIKKtcT/jSsUkOTiA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9DB8F13408;
	Tue, 15 Dec 2026 10:24:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yeQvJF4VIWupXgAAD6G6ig
	(envelope-from <mwilck@suse.com>); Tue, 15 Dec 2026 10:24:30 +0000
Message-ID: <c2e2ec01571ff0183af53228b2c3b6251daea110.camel@suse.com>
Subject: Re: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle
 repeatedly
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Tue, 15 Dec 2026 11:24:30 +0100
In-Reply-To: <ayAiDQT4LT-vn2KM@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
	 <20261210225456.142668-6-mwilck@suse.com> <axzT4way8-o3h9Dz@redhat.com>
	 <936e688a8608b25af159771617382855629c9748.camel@suse.com>
	 <ayAiDQT4LT-vn2KM@redhat.com>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: C7E311F7C1
X-Spam-Flag: NO

On Mon, 2026-12-14 at 12:06 -0500, Benjamin Marzinski wrote:
> On Mon, Dec 14, 2026 at 09:43:47AM +0100, Martin Wilck wrote:
> > On Fri, 2026-12-11 at 23:56 -0500, Benjamin Marzinski wrote:
> > > On Thu, Dec 10, 2026 at 11:54:55PM +0100, Martin Wilck wrote:
>=20
> [...]
>=20
> > > > =C2=A0size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const
> > > > char
> > > > *wwid)
> > > > =C2=A0{
> > > > =C2=A0=09char buf[WWID_SIZE], *dst;
> > > > @@ -153,6 +177,20 @@ repeat:
> > > > =C2=A0=09}
> > > > =C2=A0
> > > > =C2=A0=09*dst =3D '\0';
> > > > +
> > > > +=09/*
> > > > +=09 * The WWID may have been mangled more than once, e.g.
> > > > if
> > > > the device's
> > > > +=09 * WWID contained a \xHH sequence, which sg_inq
> > > > mangles to
> > > > \x5cxHH.
> > > > +=09 * Such sequences must be strictly avoided in WWIDs
> > > > used
> > > > by multipathd,
> > > > +=09 * because libdm mangling/unmangling will modify them,
> > > > and
> > > > because
> > > > +=09 * libdm rejects "\x5cx" right away. Therefore
> > > > unmangle
> > > > until no \xHH
> > > > +=09 * sequences are left. This terminates, because every
> > > > pass
> > > > shortens
> > > > +=09 * the string by at least 3 characters.
> > > > +=09 */
> > > > +=09if (!bad && !invalid && mangled)
> > > > +=09=09while (unmangle_in_place(buf) > 0)
> > > > +=09=09=09;
> > > > +
> > >=20
> > > If we do this, do we need to worry about this check above this,
> > > where
> > > we
> > > retry to deal with a wwid with invalid and mangled characters?
> > > Won't
> > > all the
> > > mangled characters be taken care of?
> >=20
> > After running through the first loop with !keep_invalid, there
> > should
> > be no invalid characters left in the WWID string itself. But they
> > can
> > be "recreated" from '\xHH' sequences by the libdm "round-trip" when
> > we
> > create maps.
> >=20
> > The unmangle_in_place loop is for the case where we still have
> > '\xHH'
> > sequences in the string. It can happen if the '\' itself was
> > mangled.
> > The test cases in wwid-mangle.c that are fixed by patch 5/5 are
> > examples of such arguably weird "WWIDs".
>=20
> My oversight was that if we don't set invalid to false when mangled
> is
> true, we always pick the unmodified wwid, which then would have both
> invalid and mangled characters.=20
>=20
> Also should the unmangling code (both in mangle_in_place() and in
> maybe_unmangle_wwid() itself) check _is_whitelisted_char() and set
> the
> character to '_' if it's not whitelisted, instead of just checking
> that
> it's printable with unmangled_char().

IMO, no. "not whitelisted" characters in the WWID that multipathd
internally uses are not a problem per se. libdm will mangle them anyway
when we communicate with its lower layers (which is not even strictly
necessary, because the kernel accepts almost every character as a map
name).

What we're discussing here are characters that have been previously
mangled, usually by sg_inq after the late changes. As argued in the
commit message, we can't keep any `\xHH' sequences in WWIDs because
libdm's mangle/unmangle "round trip" will corrupt the WWID. Other
characters, even unprintable ones, are only a problem when they are
printed and fed into other software. This is nothing new and has
happened before my patch set. I believe that this patch set actually
improves matters and makes multipathd's behavior more consistent,
especially for "pathological" WWIDs.

If you have examples for strings that the current code doesn't handle
well, please let me know; I will add them to the set of test cases and
try to figure out how to handle them better without breaking other
cases. Otherwise I'd be grateful if we could come to an agreement on
this patch set, and fix potential remaining issues later. I think that
"sane" WWIDs are handled pretty well now, and that the remaining
discussion is mostly about corner cases.

Regards,
Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
