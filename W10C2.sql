begin;
select * from agent;

update agent set middle = NULL;

rollback;
commit;

-- made an oopsie! clear agent

drop table securityclearance;
drop table agent;
drop table affiliation;
drop table team;
drop table mission;
drop table language;
drop table skill;
drop table affiliationrel;
drop table languagerel;
drop table skillrel;
drop table teamrel;

drop view agentview;
drop view missionview;

-- built the schema again
-- create indexes

create index on agent(agent_id);

---------- Concurrency ----------
-- Concurrency is really a simiulation of concurrency
-- Actions can happen at the same time, as long
-- as they don't conflict with each other.

-- Two actions done 'at the same time' will still
-- generally be 'serialized' and done one after
-- the other.
