Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000537;
	b=NBaFvuV8/JW7714Ka5v7O8uGvI8wesdHgq7HWjNWwb5h94s8e+IrT0Ryq6NOiCMKGzTF
	 Nrj1xUH/6tN+EFCqnemTAke8hctrD9xUACuKFfP2LiHn36EvArB+95gw7UHRjL428LoKN
	 F6cZiSGeLxnefvmPoAwhqtRBmJ5V0J1JJ/VShAm5ioatR6mooCOB2RbYE/bxQbxCXYRMv
	 CteL14Mh2wltZaCmwZCI7r8xeHD+4YyuS3+l57gIffZ29LzH8YYv9PIF6Zku898i6wRbr
	 6HVzF9vmPz71Hd8/pnugCc5CpSDd+CNPGQIeXDC13On2ACx/JH3VwXjo44EOdoOp+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000537;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=1qM+goUNx3X8Ozn0uEBOyBAo+IUrrLkxuJQORv4EJEY=;
	b=d09s8UJAUqha4oMZswgvJZRnwBhV52JNHtiACQ80LVCpPQpFbvqcAA4twFXXVhSVG2jI
	 cg/zsenboFmoyF4qXEvSAm2l2S/t+vX7zQ0qqidGn6OVb25dK8PHDj8DK203sbH0v+bLB
	 jHe53QvdsMSPQN3S4yDcTn1glJ8GD+A7spn5XHxt8bwuJRGHGoxKY7TCpCgFVaQv4wMXF
	 rNMdWhpuDYIskKpA3ahzLhdlckExVn63PYJbocRHM7sftAwgeflu3e4Rat4+t6Wj2u1Qk
	 +yNjvza0VM5LNKiy9XHOrpvlUqdoYyZzkZZTmPizkr/pNvGps7iLcsKUc1ln6hB/v6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=k5POCPbN;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=k2mpq2vT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E842606A31A
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 14:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E842606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=k5POCPbN;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=k2mpq2vT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 700D121C42;
	Fri, 11 Dec 2026 14:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797000534; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1qM+goUNx3X8Ozn0uEBOyBAo+IUrrLkxuJQORv4EJEY=;
	b=k5POCPbNqq/b7WJ6i+rDL3Neefeu7nbPkFBLSVoG5Qdvxn4yhND+AvkbSZPcaNvQAi3K+4
	19ozWtdlMv7tGyIZ0s5hMXutZivh/mXy67OcIJwowvPEPUvTTQE2bxfwe+P3H8PwdHmWfl
	RYXUL+BhaCRE0CSB5JSdzNCmlSJbLcE=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=k2mpq2vT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797000533; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1qM+goUNx3X8Ozn0uEBOyBAo+IUrrLkxuJQORv4EJEY=;
	b=k2mpq2vTok31MWppSWMfq3pqj1ZB1TPMbQSPH/RsCYi7K9K3UqPk/b2SVRFzcs2vsfI7OK
	2FsWSmbpgnsutF/3l9VLNDbHppCxcvAeqVo/Au8Sy8l/5oBXAxnOlCyuOjPcyYOyX8skEi
	u+Cih64zJyl0QuNN92uKafdiD03IMP0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2747D134B2;
	Fri, 11 Dec 2026 14:48:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id N7sVAFUNHGvyHgAAD6G6ig
	(envelope-from <mwilck@suse.com>); Fri, 11 Dec 2026 14:48:53 +0000
Message-ID: <7a1df3954b47a626442d1d6a6ae174acb8807537.camel@suse.com>
Subject: Re: [PATCH v4 0/5] multipath-tools: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>, Benjamin Marzinski
	 <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
Date: Fri, 11 Dec 2026 15:48:52 +0100
In-Reply-To: <20261210225212.142006-1-mwilck@suse.com>
References: <20261210225212.142006-1-mwilck@suse.com>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[anthropic.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 700D121C42
X-Spam-Flag: NO

On Thu, 2026-12-10 at 23:52 +0100, Martin Wilck wrote:
>=20
> Comments and questions welcome!
> Martin

Please ignore this series. Git send-email added noreply@anthropic.com
to the Cc list, and I realized too late. Fixed in the re-post. I
apologize.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
